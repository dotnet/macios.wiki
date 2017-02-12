#Intents.framework

``` diff
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/CLPlacemark+IntentsAdditions.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/CLPlacemark+IntentsAdditions.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/CLPlacemark+IntentsAdditions.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/CLPlacemark+IntentsAdditions.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,23 @@
+//
+//  CLPlacemark+IntentsAdditions.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <CoreLocation/CLPlacemark.h>
+
+@class CNPostalAddress;
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface CLPlacemark (INIntentsAdditions)
+
++ (instancetype)placemarkWithLocation:(CLLocation *)location
+                                 name:(nullable NSString *)name
+                        postalAddress:(nullable CNPostalAddress *)postalAddress API_AVAILABLE(ios(10.0), watchos(3.2));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAccountType.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAccountType.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAccountType.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAccountType.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,25 @@
+//
+//  INAccountType.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INAccountType_h
+#define INAccountType_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_ENUM(NSInteger, INAccountType) {
+    INAccountTypeUnknown = 0,
+    INAccountTypeChecking,
+    INAccountTypeCredit,
+    INAccountTypeDebit,
+    INAccountTypeInvestment,
+    INAccountTypeMortgage,
+    INAccountTypePrepaid,
+    INAccountTypeSaving,
+} API_AVAILABLE(ios(10.3), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+#endif // INAccountType_h
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INActivateCarSignalIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INActivateCarSignalIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INActivateCarSignalIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INActivateCarSignalIntent.h	2017-01-13 03:41:33.000000000 -0500
@@ -0,0 +1,98 @@
+//
+//  INActivateCarSignalIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INCarSignalOptions.h>
+
+@class INSpeakableString;
+@class INSpeakableStringResolutionResult;
+@class INCarSignalOptionsResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.3), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INActivateCarSignalIntent : INIntent
+
+- (instancetype)initWithCarName:(nullable INSpeakableString *)carName
+                        signals:(INCarSignalOptions)signals NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpeakableString *carName;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INCarSignalOptions signals;
+
+@end
+
+@class INActivateCarSignalIntentResponse;
+
+/*!
+ @brief Protocol to declare support for handling an INActivateCarSignalIntent 
+ @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(10.3), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@protocol INActivateCarSignalIntentHandling <NSObject>
+
+@required
+
+/*!
+ @brief handling method
+
+ @abstract Execute the task represented by the INActivateCarSignalIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  activateCarSignalIntent The input intent
+ @param  completion The response handling block takes a INActivateCarSignalIntentResponse containing the details of the result of having executed the intent
+
+ @see  INActivateCarSignalIntentResponse
+ */
+
+- (void)handleActivateCarSignal:(INActivateCarSignalIntent *)intent
+                     completion:(void (^)(INActivateCarSignalIntentResponse *response))completion NS_SWIFT_NAME(handle(activateCarSignal:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  activateCarSignalIntent The input intent
+ @param  completion The response block contains an INActivateCarSignalIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INActivateCarSignalIntentResponse
+
+ */
+
+- (void)confirmActivateCarSignal:(INActivateCarSignalIntent *)intent
+                      completion:(void (^)(INActivateCarSignalIntentResponse *response))completion NS_SWIFT_NAME(confirm(activateCarSignal:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  activateCarSignalIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveCarNameForActivateCarSignal:(INActivateCarSignalIntent *)intent
+                            withCompletion:(void (^)(INSpeakableStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveCarName(forActivateCarSignal:with:));
+
+- (void)resolveSignalsForActivateCarSignal:(INActivateCarSignalIntent *)intent
+                            withCompletion:(void (^)(INCarSignalOptionsResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveSignals(forActivateCarSignal:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INActivateCarSignalIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INActivateCarSignalIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INActivateCarSignalIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INActivateCarSignalIntentResponse.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,39 @@
+//
+//  INActivateCarSignalIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+#import <Intents/INCarSignalOptions.h>
+
+typedef NS_ENUM(NSInteger, INActivateCarSignalIntentResponseCode) {
+    INActivateCarSignalIntentResponseCodeUnspecified = 0,
+    INActivateCarSignalIntentResponseCodeReady,
+    INActivateCarSignalIntentResponseCodeInProgress,
+    INActivateCarSignalIntentResponseCodeSuccess,
+    INActivateCarSignalIntentResponseCodeFailure,
+    INActivateCarSignalIntentResponseCodeFailureRequiringAppLaunch,
+} API_AVAILABLE(ios(10.3), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.3), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INActivateCarSignalIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INActivateCarSignalIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INActivateCarSignalIntentResponseCode code;
+
+@property (readwrite, assign, NS_NONATOMIC_IOSONLY) INCarSignalOptions signals;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAmountType.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAmountType.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAmountType.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAmountType.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,21 @@
+//
+//  INAmountType.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INAmountType_h
+#define INAmountType_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_ENUM(NSInteger, INAmountType) {
+    INAmountTypeUnknown = 0,
+    INAmountTypeMinimumDue,
+    INAmountTypeAmountDue,
+    INAmountTypeCurrentBalance,
+} API_AVAILABLE(ios(10.3), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+#endif // INAmountType_h
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBillDetails.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBillDetails.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBillDetails.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBillDetails.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,40 @@
+//
+//  INBillDetails.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <Intents/INBillType.h>
+#import <Intents/INPaymentStatus.h>
+
+@class INBillPayee;
+@class INCurrencyAmount;
+@class INSpeakableString;
+@class INDateComponentsRange;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
+@interface INBillDetails : NSObject <NSCopying, NSSecureCoding>
+
+@property (readwrite, assign, NS_NONATOMIC_IOSONLY) INBillType billType;
+
+@property (readwrite, assign, NS_NONATOMIC_IOSONLY) INPaymentStatus paymentStatus;
+
+// e.g. "Internet bill"
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INBillPayee *billPayee;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INCurrencyAmount *amountDue;
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INCurrencyAmount *minimumDue;
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INCurrencyAmount *lateFee;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INDateComponentsRange *dueDate;
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INDateComponentsRange *paymentDate;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBillPayee.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBillPayee.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBillPayee.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBillPayee.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,34 @@
+//
+//  INBillPayee.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+@class INSpeakableString;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
+@interface INBillPayee : NSObject <NSCopying, NSSecureCoding>
+
+- (instancetype)init NS_UNAVAILABLE;
+
+- (nullable instancetype)initWithNickname:(INSpeakableString *)nickname
+                                   number:(nullable NSString *)accountNumber
+                         organizationName:(nullable INSpeakableString *)organizationName NS_DESIGNATED_INITIALIZER;
+
+// e.g. "Internet bill"
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpeakableString *nickname;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *accountNumber;
+
+// e.g. "Skylab Internet services"
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpeakableString *organizationName;
+
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBillPayeeResolutionResult.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBillPayeeResolutionResult.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBillPayeeResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBillPayeeResolutionResult.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,29 @@
+//
+//  INBillPayeeResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+@class INBillPayee;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.3), watchos(3.2))
+@interface INBillPayeeResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given value. The resolvedValue can be different than the original value. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedValue:(INBillPayee *)resolvedValue NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to disambiguate between the provided currency amounts.
++ (instancetype)disambiguationWithBillPayeesToDisambiguate:(NSArray<INBillPayee *> *)valuesToDisambiguate NS_SWIFT_NAME(disambiguation(with:));
+
+// This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
++ (instancetype)confirmationRequiredWithBillPayeeToConfirm:(nullable INBillPayee *)valueToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBillType.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBillType.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBillType.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBillType.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,40 @@
+//
+//  INBillType.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INBillType_h
+#define INBillType_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_ENUM(NSInteger, INBillType) {
+    INBillTypeUnknown = 0,
+    INBillTypeAutoInsurance,
+    INBillTypeCable,
+    INBillTypeCarLease,
+    INBillTypeCarLoan,
+    INBillTypeCreditCard,
+    INBillTypeElectricity,
+    INBillTypeGas,
+    INBillTypeGarbageAndRecycling,
+    INBillTypeHealthInsurance,
+    INBillTypeHomeInsurance,
+    INBillTypeInternet,
+    INBillTypeLifeInsurance,
+    INBillTypeMortgage,
+    INBillTypeMusicStreaming,
+    INBillTypePhone,
+    INBillTypeRent,
+    INBillTypeSewer,
+    INBillTypeStudentLoan,
+    INBillTypeTrafficTicket,
+    INBillTypeTuition,
+    INBillTypeUtilities,
+    INBillTypeWater,
+} API_AVAILABLE(ios(10.3), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+#endif // INBillType_h
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBillTypeResolutionResult.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBillTypeResolutionResult.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBillTypeResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBillTypeResolutionResult.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,27 @@
+//
+//  INBillTypeResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INBillType.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.3), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INBillTypeResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given INBillType. The resolvedValue can be different than the original INBillType. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedValue:(INBillType)resolvedValue NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
++ (instancetype)confirmationRequiredWithValueToConfirm:(INBillType)valueToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBookRestaurantReservationIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBookRestaurantReservationIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBookRestaurantReservationIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBookRestaurantReservationIntent.h	2017-01-13 03:41:34.000000000 -0500
@@ -0,0 +1,94 @@
+//
+//  INBookRestaurantReservationIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+// This API requires you to work with Apple Maps before your application can use it. For information on how to get started, please go to MapsConnect.
+//
+// http://mapsconnect.apple.com/info/extensions
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+#import <Intents/INRestaurant.h>
+#import <Intents/INRestaurantOffer.h>
+#import <Intents/INRestaurantGuest.h>
+#import <Intents/INRestaurantResolutionResult.h>
+#import <Intents/INIntegerResolutionResult.h>
+#import <Intents/INRestaurantGuestResolutionResult.h>
+#import <Intents/INStringResolutionResult.h>
+#import <Intents/INDateComponentsResolutionResult.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(macosx)
+@interface INBookRestaurantReservationIntent : INIntent <NSCopying>
+
+@property (copy, NS_NONATOMIC_IOSONLY) INRestaurant *restaurant;
+@property (copy, NS_NONATOMIC_IOSONLY) NSDateComponents *bookingDateComponents;
+@property (NS_NONATOMIC_IOSONLY) NSUInteger partySize;
+@property (copy, nullable, NS_NONATOMIC_IOSONLY) NSString *bookingIdentifier; // unique identifier supplied by vendor to this booking
+@property (copy, nullable, NS_NONATOMIC_IOSONLY) INRestaurantGuest *guest; // model object containing contact information
+@property (copy, nullable, NS_NONATOMIC_IOSONLY) INRestaurantOffer *selectedOffer; // offer selected by user, if one exists
+@property (copy, nullable, NS_NONATOMIC_IOSONLY) NSString *guestProvidedSpecialRequestText; // text captured in UI from user for special requests
+
+@end
+
+@class INBookRestaurantReservationIntentResponse;
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(macosx)
+@protocol INBookRestaurantReservationIntentHandling <NSObject>
+
+/*!
+ @brief handling method
+ 
+ @abstract Execute the task represented by the INBookRestaurantReservationIntent that's passed in
+ @discussion This method is called to actually execute the intent, the app must return a response for this intent and an NSUserActivity capturing the state that the app must be restored to at the end of handling this intent
+ 
+ @param  bookingIntent The input intent
+ @param  completion The response handling block to invoke with the response to handling the intent.
+ 
+ @see  INBookRestaurantReservationIntentResponse
+ 
+ */
+
+- (void)handleBookRestaurantReservation:(INBookRestaurantReservationIntent *)intent completion:(void (^)(INBookRestaurantReservationIntentResponse *response))completion  NS_SWIFT_NAME(handle(bookRestaurantReservation:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion These methods are called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+ 
+ @param  bookingIntent The input intent
+ @param  completion The response block contains an INBookRestaurantReservationIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+ 
+ @see INEndWorkoutIntentResponse
+ 
+ */
+
+- (void)confirmBookRestaurantReservation:(INBookRestaurantReservationIntent *)intent completion:(void (^)(INBookRestaurantReservationIntentResponse *response))completion  NS_SWIFT_NAME(confirm(bookRestaurantReservation:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion These methods are called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+ 
+ @param  bookingIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+ 
+ @see INIntentResolutionResult
+ 
+ */
+
+- (void)resolveRestaurantForBookRestaurantReservation:(INBookRestaurantReservationIntent *)intent withCompletion:(void(^)(INRestaurantResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveRestaurant(for:completion:));
+- (void)resolveBookingDateComponentsForBookRestaurantReservation:(INBookRestaurantReservationIntent *)intent withCompletion:(void(^)(INDateComponentsResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveBookingDateComponents(for:completion:));
+- (void)resolvePartySizeForBookRestaurantReservation:(INBookRestaurantReservationIntent *)intent withCompletion:(void(^)(INIntegerResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolvePartySize(for:completion:));
+- (void)resolveGuestForBookRestaurantReservation:(INBookRestaurantReservationIntent *)intent withCompletion:(void(^)(INRestaurantGuestResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveGuest(for:completion:));
+- (void)resolveGuestProvidedSpecialRequestTextForBookRestaurantReservation:(INBookRestaurantReservationIntent *)intent withCompletion:(void(^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveGuestProvidedSpecialRequestText(for:completion:));
+
+@end
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBookRestaurantReservationIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBookRestaurantReservationIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBookRestaurantReservationIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBookRestaurantReservationIntentResponse.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,36 @@
+//
+//  INBookRestaurantReservationIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+// This API requires you to work with Apple Maps before your application can use it. For information on how to get started, please go to MapsConnect.
+//
+// http://mapsconnect.apple.com/info/extensions
+
+#import <Intents/INIntentResponse.h>
+#import <Intents/INRestaurantReservationUserBooking.h>
+
+typedef NS_ENUM(NSInteger, INBookRestaurantReservationIntentCode) {
+    INBookRestaurantReservationIntentCodeSuccess = 0,
+    INBookRestaurantReservationIntentCodeDenied,
+    INBookRestaurantReservationIntentCodeFailure,
+    INBookRestaurantReservationIntentCodeFailureRequiringAppLaunch,
+    INBookRestaurantReservationIntentCodeFailureRequiringAppLaunchMustVerifyCredentials,
+    INBookRestaurantReservationIntentCodeFailureRequiringAppLaunchServiceTemporarilyUnavailable
+};
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(macosx)
+@interface INBookRestaurantReservationIntentResponse : INIntentResponse
+
+- (instancetype)initWithCode:(INBookRestaurantReservationIntentCode)code userActivity:(nullable NSUserActivity *)userActivity;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INBookRestaurantReservationIntentCode code;
+
+@property (copy, nullable, NS_NONATOMIC_IOSONLY) INRestaurantReservationUserBooking *userBooking; // the userBooking that has been confirmed
+
+@end
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBooleanResolutionResult.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBooleanResolutionResult.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBooleanResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBooleanResolutionResult.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,23 @@
+//
+//  INBooleanResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
+@interface INBooleanResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed with a given value. The resolvedValue need not be identical to the input value. If the app extension wants to continue with a 'nil' value, it must use +notRequired.
++ (instancetype)successWithResolvedValue:(BOOL)resolvedValue NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to confirm if this is the boolean value with which the user wants to continue.
++ (instancetype)confirmationRequiredWithValueToConfirm:(nullable NSNumber *)valueToConfirm NS_REFINED_FOR_SWIFT;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallCapabilityOptions.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallCapabilityOptions.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallCapabilityOptions.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallCapabilityOptions.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,19 @@
+//
+//  INCallCapabilityOptions.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INCallCapabilityOptions_h
+#define INCallCapabilityOptions_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_OPTIONS(NSUInteger, INCallCapabilityOptions) {
+    INCallCapabilityOptionAudioCall = (1UL << 0),
+    INCallCapabilityOptionVideoCall = (1UL << 1),
+} API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2));
+
+#endif // INCallCapabilityOptions_h
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordType.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordType.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordType.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordType.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,21 @@
+//
+//  INCallRecordType.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INCallRecordType_h
+#define INCallRecordType_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_ENUM(NSInteger, INCallRecordType) {
+    INCallRecordTypeUnknown = 0,
+    INCallRecordTypeOutgoing,
+    INCallRecordTypeMissed,
+    INCallRecordTypeReceived,
+} API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2));
+
+#endif // INCallRecordType_h
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordTypeResolutionResult.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordTypeResolutionResult.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordTypeResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordTypeResolutionResult.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,26 @@
+//
+//  INCallRecordTypeResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INCallRecordType.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+@interface INCallRecordTypeResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given INCallRecordType. The resolvedValue can be different than the original INCallRecordType. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedValue:(INCallRecordType)resolvedValue NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
++ (instancetype)confirmationRequiredWithValueToConfirm:(INCallRecordType)valueToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelWorkoutIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelWorkoutIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelWorkoutIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelWorkoutIntent.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,90 @@
+//
+//  INCancelWorkoutIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+@class INSpeakableString;
+@class INSpeakableStringResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INCancelWorkoutIntent : INIntent
+
+// Designated initializer. The `workoutName` can use `INWorkoutNameIdentifier` as its `identifier` parameter.
+- (instancetype)initWithWorkoutName:(nullable INSpeakableString *)workoutName NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpeakableString *workoutName;
+
+@end
+
+@class INCancelWorkoutIntentResponse;
+
+/*!
+ @brief Protocol to declare support for handling an INCancelWorkoutIntent 
+ @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@protocol INCancelWorkoutIntentHandling <NSObject>
+
+@required
+
+/*!
+ @brief handling method
+
+ @abstract Execute the task represented by the INCancelWorkoutIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  cancelWorkoutIntent The input intent
+ @param  completion The response handling block takes a INCancelWorkoutIntentResponse containing the details of the result of having executed the intent
+
+ @see  INCancelWorkoutIntentResponse
+ */
+
+- (void)handleCancelWorkout:(INCancelWorkoutIntent *)intent
+                 completion:(void (^)(INCancelWorkoutIntentResponse *response))completion NS_SWIFT_NAME(handle(cancelWorkout:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  cancelWorkoutIntent The input intent
+ @param  completion The response block contains an INCancelWorkoutIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INCancelWorkoutIntentResponse
+
+ */
+
+- (void)confirmCancelWorkout:(INCancelWorkoutIntent *)intent
+                  completion:(void (^)(INCancelWorkoutIntentResponse *response))completion NS_SWIFT_NAME(confirm(cancelWorkout:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  cancelWorkoutIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveWorkoutNameForCancelWorkout:(INCancelWorkoutIntent *)intent
+                            withCompletion:(void (^)(INSpeakableStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveWorkoutName(forCancelWorkout:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelWorkoutIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelWorkoutIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelWorkoutIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelWorkoutIntentResponse.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,35 @@
+//
+//  INCancelWorkoutIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+typedef NS_ENUM(NSInteger, INCancelWorkoutIntentResponseCode) {
+    INCancelWorkoutIntentResponseCodeUnspecified = 0,
+    INCancelWorkoutIntentResponseCodeReady,
+    INCancelWorkoutIntentResponseCodeContinueInApp,
+    INCancelWorkoutIntentResponseCodeFailure,
+    INCancelWorkoutIntentResponseCodeFailureRequiringAppLaunch,
+    INCancelWorkoutIntentResponseCodeFailureNoMatchingWorkout,
+} API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INCancelWorkoutIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INCancelWorkoutIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INCancelWorkoutIntentResponseCode code;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarAirCirculationMode.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarAirCirculationMode.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarAirCirculationMode.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarAirCirculationMode.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,20 @@
+//
+//  INCarAirCirculationMode.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INCarAirCirculationMode_h
+#define INCarAirCirculationMode_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_ENUM(NSInteger, INCarAirCirculationMode) {
+    INCarAirCirculationModeUnknown = 0,
+    INCarAirCirculationModeFreshAir,
+    INCarAirCirculationModeRecirculateAir,
+} API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx);
+
+#endif // INCarAirCirculationMode_h
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarAirCirculationModeResolutionResult.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarAirCirculationModeResolutionResult.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarAirCirculationModeResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarAirCirculationModeResolutionResult.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,27 @@
+//
+//  INCarAirCirculationModeResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INCarAirCirculationMode.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(macosx)
+@interface INCarAirCirculationModeResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given INCarAirCirculationMode. The resolvedValue can be different than the original INCarAirCirculationMode. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedValue:(INCarAirCirculationMode)resolvedValue NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
++ (instancetype)confirmationRequiredWithValueToConfirm:(INCarAirCirculationMode)valueToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarAudioSource.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarAudioSource.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarAudioSource.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarAudioSource.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,27 @@
+//
+//  INCarAudioSource.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INCarAudioSource_h
+#define INCarAudioSource_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_ENUM(NSInteger, INCarAudioSource) {
+    INCarAudioSourceUnknown = 0,
+    INCarAudioSourceCarPlay,
+    INCarAudioSourceiPod,
+    INCarAudioSourceRadio,
+    INCarAudioSourceBluetooth,
+    INCarAudioSourceAUX,
+    INCarAudioSourceUSB,
+    INCarAudioSourceMemoryCard,
+    INCarAudioSourceOpticalDrive,
+    INCarAudioSourceHardDrive,
+} API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx);
+
+#endif // INCarAudioSource_h
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarAudioSourceResolutionResult.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarAudioSourceResolutionResult.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarAudioSourceResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarAudioSourceResolutionResult.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,27 @@
+//
+//  INCarAudioSourceResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INCarAudioSource.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(macosx)
+@interface INCarAudioSourceResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given INCarAudioSource. The resolvedValue can be different than the original INCarAudioSource. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedValue:(INCarAudioSource)resolvedValue NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
++ (instancetype)confirmationRequiredWithValueToConfirm:(INCarAudioSource)valueToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarDefroster.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarDefroster.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarDefroster.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarDefroster.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,21 @@
+//
+//  INCarDefroster.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INCarDefroster_h
+#define INCarDefroster_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_ENUM(NSInteger, INCarDefroster) {
+    INCarDefrosterUnknown = 0,
+    INCarDefrosterFront,
+    INCarDefrosterRear,
+    INCarDefrosterAll,
+} API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx);
+
+#endif // INCarDefroster_h
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarDefrosterResolutionResult.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarDefrosterResolutionResult.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarDefrosterResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarDefrosterResolutionResult.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,27 @@
+//
+//  INCarDefrosterResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INCarDefroster.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(macosx)
+@interface INCarDefrosterResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given INCarDefroster. The resolvedValue can be different than the original INCarDefroster. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedValue:(INCarDefroster)resolvedValue NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
++ (instancetype)confirmationRequiredWithValueToConfirm:(INCarDefroster)valueToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarSeat.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarSeat.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarSeat.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarSeat.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,30 @@
+//
+//  INCarSeat.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INCarSeat_h
+#define INCarSeat_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_ENUM(NSInteger, INCarSeat) {
+    INCarSeatUnknown = 0,
+    INCarSeatDriver,
+    INCarSeatPassenger,
+    INCarSeatFrontLeft,
+    INCarSeatFrontRight,
+    INCarSeatFront,
+    INCarSeatRearLeft,
+    INCarSeatRearRight,
+    INCarSeatRear,
+    INCarSeatThirdRowLeft,
+    INCarSeatThirdRowRight,
+    INCarSeatThirdRow,
+    INCarSeatAll,
+} API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx);
+
+#endif // INCarSeat_h
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarSeatResolutionResult.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarSeatResolutionResult.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarSeatResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarSeatResolutionResult.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,27 @@
+//
+//  INCarSeatResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INCarSeat.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(macosx)
+@interface INCarSeatResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given INCarSeat. The resolvedValue can be different than the original INCarSeat. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedValue:(INCarSeat)resolvedValue NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
++ (instancetype)confirmationRequiredWithValueToConfirm:(INCarSeat)valueToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarSignalOptions.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarSignalOptions.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarSignalOptions.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarSignalOptions.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,19 @@
+//
+//  INCarSignalOptions.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INCarSignalOptions_h
+#define INCarSignalOptions_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_OPTIONS(NSUInteger, INCarSignalOptions) {
+    INCarSignalOptionHorn = (1UL << 0),
+    INCarSignalOptionHazardLights = (1UL << 1),
+} API_AVAILABLE(ios(10.3), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+#endif // INCarSignalOptions_h
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarSignalOptionsResolutionResult.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarSignalOptionsResolutionResult.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarSignalOptionsResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarSignalOptionsResolutionResult.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,27 @@
+//
+//  INCarSignalOptionsResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INCarSignalOptions.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.3), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INCarSignalOptionsResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given INCarSignalOptions. The resolvedValue can be different than the original INCarSignalOptions. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedValue:(INCarSignalOptions)resolvedValue NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
++ (instancetype)confirmationRequiredWithValueToConfirm:(INCarSignalOptions)valueToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INConditionalOperator.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INConditionalOperator.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INConditionalOperator.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INConditionalOperator.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,19 @@
+//
+//  INConditionalOperator.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INConditionalOperator_h
+#define INConditionalOperator_h
+
+#import <Foundation/Foundation.h>
+
+typedef NS_ENUM(NSInteger, INConditionalOperator) {
+    INConditionalOperatorAll = 0,
+    INConditionalOperatorAny,
+    INConditionalOperatorNone,
+} API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2));
+
+#endif // INConditionalOperator_h
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCurrencyAmount.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCurrencyAmount.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCurrencyAmount.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCurrencyAmount.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,27 @@
+//
+//  INCurrencyAmount.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
+@interface INCurrencyAmount : NSObject <NSCopying, NSSecureCoding>
+
+- (instancetype)init NS_UNAVAILABLE;
+
+- (instancetype)initWithAmount:(NSDecimalNumber *)amount
+                  currencyCode:(NSString *)currencyCode NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSDecimalNumber *amount;
+
+// The ISO 4217 currency code that applies to the monetary amount.
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *currencyCode;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCurrencyAmountResolutionResult.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCurrencyAmountResolutionResult.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCurrencyAmountResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCurrencyAmountResolutionResult.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,29 @@
+//
+//  INCurrencyAmountResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+@class INCurrencyAmount;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
+@interface INCurrencyAmountResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given INCurrencyAmount. The resolvedCurrencyAmount can be different than the original INCurrencyAmount. This allows app extension to apply business logic constraints. For example, the extension could round the amount to the nearest dollar.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedCurrencyAmount:(INCurrencyAmount *)resolvedCurrencyAmount NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to disambiguate between the provided currency amounts.
++ (instancetype)disambiguationWithCurrencyAmountsToDisambiguate:(NSArray<INCurrencyAmount *> *)currencyAmountsToDisambiguate NS_SWIFT_NAME(disambiguation(with:));
+
+// This resolution result is to ask Siri to confirm if this is the currency amount with which the user wants to continue.
++ (instancetype)confirmationRequiredWithCurrencyAmountToConfirm:(nullable INCurrencyAmount *)currencyAmountToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateComponentsRange.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateComponentsRange.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateComponentsRange.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateComponentsRange.h	2017-01-12 20:09:32.000000000 -0500
@@ -0,0 +1,26 @@
+//
+//  INDateComponentsRange.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+@interface INDateComponentsRange : NSObject <NSCopying, NSSecureCoding>
+
+- (instancetype)init NS_UNAVAILABLE;
+
+- (instancetype)initWithStartDateComponents:(nullable NSDateComponents *)startDateComponents
+                          endDateComponents:(nullable NSDateComponents *)endDateComponents NS_DESIGNATED_INITIALIZER;
+
+@property (copy, readonly, nullable, NS_NONATOMIC_IOSONLY) NSDateComponents *startDateComponents;
+
+@property (copy, readonly, nullable, NS_NONATOMIC_IOSONLY) NSDateComponents *endDateComponents;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateComponentsRangeResolutionResult.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateComponentsRangeResolutionResult.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateComponentsRangeResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateComponentsRangeResolutionResult.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,29 @@
+//
+//  INDateComponentsRangeResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+@class INDateComponentsRange;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+@interface INDateComponentsRangeResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given INDateComponentsRange. The resolvedDateComponentsRange can be different than the original INDateComponentsRange. This allows app extensions to pick a suitable range.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedDateComponentsRange:(INDateComponentsRange *)resolvedDateComponentsRange NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to disambiguate between the provided date components ranges.
++ (instancetype)disambiguationWithDateComponentsRangesToDisambiguate:(NSArray<INDateComponentsRange *> *)dateComponentsRangesToDisambiguate NS_SWIFT_NAME(disambiguation(with:));
+
+// This resolution result is to ask Siri to confirm if this is the date components range with which the user wants to continue.
++ (instancetype)confirmationRequiredWithDateComponentsRangeToConfirm:(nullable INDateComponentsRange *)dateComponentsRangeToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateComponentsResolutionResult.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateComponentsResolutionResult.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateComponentsResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateComponentsResolutionResult.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,27 @@
+//
+//  INDateComponentsResolutionResult.m
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+@interface INDateComponentsResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given NSDateComponents. The resolvedDateComponents can be different than the original NSDateComponents. This allows app extensions to apply business logic constraints. For example, the extension could round the interval to the nearest day.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedDateComponents:(NSDateComponents *)resolvedDateComponents NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to disambiguate between the provided dateComponentss.
++ (instancetype)disambiguationWithDateComponentsToDisambiguate:(NSArray<NSDateComponents *> *)dateComponentsToDisambiguate NS_SWIFT_NAME(disambiguation(with:));
+
+// This resolution result is to ask Siri to confirm if this is the dateComponents with which the user wants to continue.
++ (instancetype)confirmationRequiredWithDateComponentsToConfirm:(nullable NSDateComponents *)dateComponentsToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDomainHandling.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDomainHandling.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDomainHandling.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDomainHandling.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,74 @@
+//
+//  INDomainHandling.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntents.h>
+
+#if !TARGET_OS_WATCH
+API_AVAILABLE(macosx(10.12), ios(10.0))
+@protocol INCallsDomainHandling <INStartAudioCallIntentHandling, INStartVideoCallIntentHandling, INSearchCallHistoryIntentHandling>
+@end
+#else
+API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+@protocol INCallsDomainHandling <INStartAudioCallIntentHandling, INSearchCallHistoryIntentHandling>
+@end
+#endif
+
+API_AVAILABLE(ios(10.3), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@protocol INCarCommandsDomainHandling <INActivateCarSignalIntentHandling, INSetCarLockStatusIntentHandling, INGetCarLockStatusIntentHandling, INGetCarPowerLevelStatusIntentHandling>
+@end
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(macosx, watchos)
+@protocol INCarPlayDomainHandling <INSetAudioSourceInCarIntentHandling, INSetClimateSettingsInCarIntentHandling, INSetDefrosterSettingsInCarIntentHandling, INSetSeatSettingsInCarIntentHandling, INSetProfileInCarIntentHandling, INSaveProfileInCarIntentHandling>
+@end
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@protocol INWorkoutsDomainHandling <INStartWorkoutIntentHandling, INPauseWorkoutIntentHandling, INEndWorkoutIntentHandling, INCancelWorkoutIntentHandling, INResumeWorkoutIntentHandling>
+@end
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(macosx, watchos)
+@protocol INRadioDomainHandling <INSetRadioStationIntentHandling>
+@end
+
+#if !TARGET_OS_WATCH
+API_AVAILABLE(macosx(10.12), ios(10.0))
+@protocol INMessagesDomainHandling <INSendMessageIntentHandling, INSearchForMessagesIntentHandling, INSetMessageAttributeIntentHandling>
+@end
+#else
+API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+@protocol INMessagesDomainHandling <INSendMessageIntentHandling, INSearchForMessagesIntentHandling>
+@end
+#endif
+
+#if __IPHONE_OS_VERSION_MAX_ALLOWED >= 100300
+
+API_AVAILABLE(ios(10.3), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@protocol INPaymentsDomainHandling <INSendPaymentIntentHandling, INRequestPaymentIntentHandling, INPayBillIntentHandling, INSearchForBillsIntentHandling>
+@end
+
+#else
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(macosx)
+@protocol INPaymentsDomainHandling <INSendPaymentIntentHandling, INRequestPaymentIntentHandling>
+@end
+
+#endif
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@protocol INPhotosDomainHandling <INSearchForPhotosIntentHandling, INStartPhotoPlaybackIntentHandling>
+@end
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@protocol INRidesharingDomainHandling <INListRideOptionsIntentHandling, INRequestRideIntentHandling, INGetRideStatusIntentHandling>
+@end
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDoubleResolutionResult.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDoubleResolutionResult.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDoubleResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDoubleResolutionResult.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,24 @@
+//
+//  INDoubleResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
+@interface INDoubleResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given number. The resolvedValue can be different than the original number. This allows app extensions to apply business logic constraints. For example, the extension could precisely control rounding the value.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedValue:(double)resolvedValue NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to confirm if this is the double value with which the user wants to continue.
++ (instancetype)confirmationRequiredWithValueToConfirm:(nullable NSNumber *)valueToConfirm NS_REFINED_FOR_SWIFT;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INEndWorkoutIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INEndWorkoutIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INEndWorkoutIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INEndWorkoutIntent.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,90 @@
+//
+//  INEndWorkoutIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+@class INSpeakableString;
+@class INSpeakableStringResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INEndWorkoutIntent : INIntent
+
+// Designated initializer. The `workoutName` can use `INWorkoutNameIdentifier` as its `identifier` parameter.
+- (instancetype)initWithWorkoutName:(nullable INSpeakableString *)workoutName NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpeakableString *workoutName;
+
+@end
+
+@class INEndWorkoutIntentResponse;
+
+/*!
+ @brief Protocol to declare support for handling an INEndWorkoutIntent 
+ @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@protocol INEndWorkoutIntentHandling <NSObject>
+
+@required
+
+/*!
+ @brief handling method
+
+ @abstract Execute the task represented by the INEndWorkoutIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  endWorkoutIntent The input intent
+ @param  completion The response handling block takes a INEndWorkoutIntentResponse containing the details of the result of having executed the intent
+
+ @see  INEndWorkoutIntentResponse
+ */
+
+- (void)handleEndWorkout:(INEndWorkoutIntent *)intent
+              completion:(void (^)(INEndWorkoutIntentResponse *response))completion NS_SWIFT_NAME(handle(endWorkout:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  endWorkoutIntent The input intent
+ @param  completion The response block contains an INEndWorkoutIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INEndWorkoutIntentResponse
+
+ */
+
+- (void)confirmEndWorkout:(INEndWorkoutIntent *)intent
+               completion:(void (^)(INEndWorkoutIntentResponse *response))completion NS_SWIFT_NAME(confirm(endWorkout:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  endWorkoutIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveWorkoutNameForEndWorkout:(INEndWorkoutIntent *)intent
+                         withCompletion:(void (^)(INSpeakableStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveWorkoutName(forEndWorkout:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INEndWorkoutIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INEndWorkoutIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INEndWorkoutIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INEndWorkoutIntentResponse.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,35 @@
+//
+//  INEndWorkoutIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+typedef NS_ENUM(NSInteger, INEndWorkoutIntentResponseCode) {
+    INEndWorkoutIntentResponseCodeUnspecified = 0,
+    INEndWorkoutIntentResponseCodeReady,
+    INEndWorkoutIntentResponseCodeContinueInApp,
+    INEndWorkoutIntentResponseCodeFailure,
+    INEndWorkoutIntentResponseCodeFailureRequiringAppLaunch,
+    INEndWorkoutIntentResponseCodeFailureNoMatchingWorkout,
+} API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INEndWorkoutIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INEndWorkoutIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INEndWorkoutIntentResponseCode code;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INExtension.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INExtension.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INExtension.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INExtension.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,17 @@
+//
+//  INExtension.h
+//
+//  Copyright © 2015 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <Intents/INIntentHandlerProviding.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+@interface INExtension : NSObject <INIntentHandlerProviding>
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingDefaultsIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingDefaultsIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingDefaultsIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingDefaultsIntent.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,78 @@
+//
+//  INGetAvailableRestaurantReservationBookingDefaultsIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+// This API requires you to work with Apple Maps before your application can use it. For information on how to get started, please go to MapsConnect.
+//
+// http://mapsconnect.apple.com/info/extensions
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+#import <Intents/INRestaurant.h>
+#import <Intents/INRestaurantResolutionResult.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(macosx)
+@interface INGetAvailableRestaurantReservationBookingDefaultsIntent : INIntent
+
+@property (copy, nullable, NS_NONATOMIC_IOSONLY) INRestaurant *restaurant; // an optional restaurant that the extension may or may not use to tailor reservation defaults
+
+@end
+
+@class INGetAvailableRestaurantReservationBookingDefaultsIntentResponse;
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(macosx)
+@protocol INGetAvailableRestaurantReservationBookingDefaultsIntentHandling <NSObject>
+
+/*!
+ @brief handling method
+ 
+ @abstract Execute the task represented by the INGetAvailableRestaurantReservationBookingDefaultsIntent that's passed in
+ @discussion This method is called to actually execute the intent, the app must return a response for this intent and an NSUserActivity capturing the state that the app must be restored to at the end of handling this intent
+ 
+ @param  bookingDefaultsIntent The input intent
+ @param  completion The response handling block to invoke with the response to handling the intent.
+ 
+ @see  INGetAvailableRestaurantReservationBookingDefaultsIntentResponse
+ 
+ */
+
+- (void)handleGetAvailableRestaurantReservationBookingDefaults:(INGetAvailableRestaurantReservationBookingDefaultsIntent *)intent completion:(void (^)(INGetAvailableRestaurantReservationBookingDefaultsIntentResponse *response))completion NS_SWIFT_NAME(handle(getAvailableRestaurantReservationBookingDefaults:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion These methods are called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+ 
+ @param  bookingDefaultsIntent The input intent
+ @param  completion The response block contains an INGetAvailableRestaurantReservationBookingDefaultsIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+ 
+ @see INGetAvailableRestaurantReservationBookingDefaultsIntentResponse
+ 
+ */
+
+- (void)confirmGetAvailableRestaurantReservationBookingDefaults:(INGetAvailableRestaurantReservationBookingDefaultsIntent *)intent completion:(void (^)(INGetAvailableRestaurantReservationBookingDefaultsIntentResponse *response))completion NS_SWIFT_NAME(confirm(getAvailableRestaurantReservationBookingDefaults:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion These methods are called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+ 
+ @param  bookingDefaultsIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+ 
+ @see INGetAvailableRestaurantReservationBookingDefaultsIntentResponse
+ 
+ */
+
+- (void)resolveRestaurantForGetAvailableRestaurantReservationBookingDefaults:(INGetAvailableRestaurantReservationBookingDefaultsIntent *)intent withCompletion:(void(^)(INRestaurantResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveRestaurant(for:completion:));
+
+@end
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingDefaultsIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingDefaultsIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingDefaultsIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingDefaultsIntentResponse.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,37 @@
+//
+//  INGetAvailableRestaurantReservationBookingDefaultsIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+// This API requires you to work with Apple Maps before your application can use it. For information on how to get started, please go to MapsConnect.
+//
+// http://mapsconnect.apple.com/info/extensions
+
+#import <Intents/INIntentResponse.h>
+#import <Intents/INImage.h>
+
+typedef NS_ENUM(NSInteger, INGetAvailableRestaurantReservationBookingDefaultsIntentResponseCode) {
+    INGetAvailableRestaurantReservationBookingDefaultsIntentResponseCodeSuccess,
+    INGetAvailableRestaurantReservationBookingDefaultsIntentResponseCodeFailure,
+    INGetAvailableRestaurantReservationBookingDefaultsIntentResponseCodeUnspecified
+};
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(macosx)
+@interface INGetAvailableRestaurantReservationBookingDefaultsIntentResponse : INIntentResponse
+
+@property (readonly, NS_NONATOMIC_IOSONLY) NSUInteger defaultPartySize; // default party size for an available bookings request
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) NSDate *defaultBookingDate; // default booking time for an available bookings request
+@property (nullable, NS_NONATOMIC_IOSONLY) NSNumber *maximumPartySize;
+@property (nullable, NS_NONATOMIC_IOSONLY) NSNumber *minimumPartySize;
+@property (copy, NS_NONATOMIC_IOSONLY) INImage *providerImage;
+
+- (instancetype)initWithDefaultPartySize:(NSUInteger)defaultPartySize defaultBookingDate:(NSDate *)defaultBookingDate code:(INGetAvailableRestaurantReservationBookingDefaultsIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INGetAvailableRestaurantReservationBookingDefaultsIntentResponseCode code;
+
+@end
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingsIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingsIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingsIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingsIntent.h	2017-01-12 19:58:56.000000000 -0500
@@ -0,0 +1,91 @@
+//
+//  INGetAvailableRestaurantReservationBookingsIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+// This API requires you to work with Apple Maps before your application can use it. For information on how to get started, please go to MapsConnect.
+//
+// http://mapsconnect.apple.com/info/extensions
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+#import <Intents/INRestaurant.h>
+#import <Intents/INRestaurantResolutionResult.h>
+#import <Intents/INIntegerResolutionResult.h>
+#import <Intents/INDateComponentsResolutionResult.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(macosx)
+@interface INGetAvailableRestaurantReservationBookingsIntent : INIntent <NSCopying>
+
+@property (copy, NS_NONATOMIC_IOSONLY) INRestaurant *restaurant;
+@property (NS_NONATOMIC_IOSONLY) NSUInteger partySize;
+
+@property (copy, nullable, NS_NONATOMIC_IOSONLY) NSDateComponents *preferredBookingDateComponents;
+
+@property (copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *maximumNumberOfResults; // if the caller has a preferred maximum number of results, one can optionally be specified. a nil here leaves it up to the extension
+
+@property (copy, nullable, NS_NONATOMIC_IOSONLY) NSDate *earliestBookingDateForResults;
+@property (copy, nullable, NS_NONATOMIC_IOSONLY) NSDate *latestBookingDateForResults;
+
+@end
+
+@class INGetAvailableRestaurantReservationBookingsIntentResponse;
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(macosx)
+@protocol INGetAvailableRestaurantReservationBookingsIntentHandling <NSObject>
+
+/*!
+ @brief handling method
+ 
+ @abstract Execute the task represented by the INGetAvailableRestaurantReservationBookingsIntent that's passed in
+ @discussion This method is called to actually execute the intent, the app must return a response for this intent and an NSUserActivity capturing the state that the app must be restored to at the end of handling this intent
+ 
+ @param  showBookingsIntent The input intent
+ @param  completion The response handling block to invoke with the response to handling the intent.
+ 
+ @see  INGetAvailableRestaurantReservationBookingsIntentResponse
+ 
+ */
+
+- (void)handleGetAvailableRestaurantReservationBookings:(INGetAvailableRestaurantReservationBookingsIntent *)intent completion:(void (^)(INGetAvailableRestaurantReservationBookingsIntentResponse *response))completion NS_SWIFT_NAME(handle(getAvailableRestaurantReservationBookings:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion These methods are called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+ 
+ @param  bookingDefaultsIntent The input intent
+ @param  completion The response block contains an INGetAvailableRestaurantReservationBookingDefaultsIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+ 
+ @see INGetAvailableRestaurantReservationBookingsIntentResponse
+ 
+ */
+
+- (void)confirmGetAvailableRestaurantReservationBookings:(INGetAvailableRestaurantReservationBookingsIntent *)intent completion:(void (^)(INGetAvailableRestaurantReservationBookingsIntentResponse *response))completion NS_SWIFT_NAME(confirm(getAvailableRestaurantReservationBookings:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion These methods are called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+ 
+ @param  bookingDefaultsIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+ 
+ @see INGetAvailableRestaurantReservationBookingsIntentResponse
+ 
+ */
+
+- (void)resolveRestaurantForGetAvailableRestaurantReservationBookings:(INGetAvailableRestaurantReservationBookingsIntent *)intent withCompletion:(void(^)(INRestaurantResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveRestaurant(for:completion:));
+- (void)resolvePartySizeForGetAvailableRestaurantReservationBookings:(INGetAvailableRestaurantReservationBookingsIntent *)intent withCompletion:(void(^)(INIntegerResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolvePartySize(for:completion:));
+- (void)resolvePreferredBookingDateComponentsForGetAvailableRestaurantReservationBookings:(INGetAvailableRestaurantReservationBookingsIntent *)intent withCompletion:(void(^)(INDateComponentsResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolvePreferredBookingDateComponents(for:completion:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingsIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingsIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingsIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingsIntentResponse.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,38 @@
+//
+//  INGetAvailableRestaurantReservationBookingsIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+// This API requires you to work with Apple Maps before your application can use it. For information on how to get started, please go to MapsConnect.
+//
+// http://mapsconnect.apple.com/info/extensions
+
+#import <Intents/INIntentResponse.h>
+#import <Intents/INRestaurantReservationBooking.h>
+#import <Intents/INTermsAndConditions.h>
+
+typedef NS_ENUM(NSInteger, INGetAvailableRestaurantReservationBookingsIntentCode) {
+    INGetAvailableRestaurantReservationBookingsIntentCodeSuccess,
+    INGetAvailableRestaurantReservationBookingsIntentCodeFailure,
+    INGetAvailableRestaurantReservationBookingsIntentCodeFailureRequestUnsatisfiable,
+    INGetAvailableRestaurantReservationBookingsIntentCodeFailureRequestUnspecified
+};
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(macosx)
+@interface INGetAvailableRestaurantReservationBookingsIntentResponse : INIntentResponse
+
+- (instancetype)initWithAvailableBookings:(NSArray<INRestaurantReservationBooking *> *)availableBookings code:(INGetAvailableRestaurantReservationBookingsIntentCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INGetAvailableRestaurantReservationBookingsIntentCode code;
+
+@property (copy, nullable, NS_NONATOMIC_IOSONLY) NSString *localizedRestaurantDescriptionText; // An optional string to be displayed in UI that allows the vendor to specify details or history about the restaurant.
+@property (copy, nullable, NS_NONATOMIC_IOSONLY) NSString *localizedBookingAdvisementText; // An optional string to be displayed in UI that allows the vendor to detail things like specials or incentives.
+@property (copy, nullable, NS_NONATOMIC_IOSONLY) INTermsAndConditions *termsAndConditions; // An optional object allowing the vendor to display terms of use for its service
+@property (readonly, NS_NONATOMIC_IOSONLY) NSArray<INRestaurantReservationBooking *> *availableBookings;
+
+@end
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarLockStatusIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarLockStatusIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarLockStatusIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarLockStatusIntent.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,89 @@
+//
+//  INGetCarLockStatusIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+@class INSpeakableString;
+@class INSpeakableStringResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.3), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INGetCarLockStatusIntent : INIntent
+
+- (instancetype)initWithCarName:(nullable INSpeakableString *)carName NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpeakableString *carName;
+
+@end
+
+@class INGetCarLockStatusIntentResponse;
+
+/*!
+ @brief Protocol to declare support for handling an INGetCarLockStatusIntent 
+ @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(10.3), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@protocol INGetCarLockStatusIntentHandling <NSObject>
+
+@required
+
+/*!
+ @brief handling method
+
+ @abstract Execute the task represented by the INGetCarLockStatusIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  getCarLockStatusIntent The input intent
+ @param  completion The response handling block takes a INGetCarLockStatusIntentResponse containing the details of the result of having executed the intent
+
+ @see  INGetCarLockStatusIntentResponse
+ */
+
+- (void)handleGetCarLockStatus:(INGetCarLockStatusIntent *)intent
+                    completion:(void (^)(INGetCarLockStatusIntentResponse *response))completion NS_SWIFT_NAME(handle(getCarLockStatus:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  getCarLockStatusIntent The input intent
+ @param  completion The response block contains an INGetCarLockStatusIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INGetCarLockStatusIntentResponse
+
+ */
+
+- (void)confirmGetCarLockStatus:(INGetCarLockStatusIntent *)intent
+                     completion:(void (^)(INGetCarLockStatusIntentResponse *response))completion NS_SWIFT_NAME(confirm(getCarLockStatus:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  getCarLockStatusIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveCarNameForGetCarLockStatus:(INGetCarLockStatusIntent *)intent
+                           withCompletion:(void (^)(INSpeakableStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveCarName(forGetCarLockStatus:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarLockStatusIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarLockStatusIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarLockStatusIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarLockStatusIntentResponse.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,37 @@
+//
+//  INGetCarLockStatusIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+typedef NS_ENUM(NSInteger, INGetCarLockStatusIntentResponseCode) {
+    INGetCarLockStatusIntentResponseCodeUnspecified = 0,
+    INGetCarLockStatusIntentResponseCodeReady,
+    INGetCarLockStatusIntentResponseCodeInProgress,
+    INGetCarLockStatusIntentResponseCodeSuccess,
+    INGetCarLockStatusIntentResponseCodeFailure,
+    INGetCarLockStatusIntentResponseCodeFailureRequiringAppLaunch,
+} API_AVAILABLE(ios(10.3), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.3), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INGetCarLockStatusIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INGetCarLockStatusIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INGetCarLockStatusIntentResponseCode code;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *locked NS_REFINED_FOR_SWIFT;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarPowerLevelStatusIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarPowerLevelStatusIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarPowerLevelStatusIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarPowerLevelStatusIntent.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,89 @@
+//
+//  INGetCarPowerLevelStatusIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+@class INSpeakableString;
+@class INSpeakableStringResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.3), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INGetCarPowerLevelStatusIntent : INIntent
+
+- (instancetype)initWithCarName:(nullable INSpeakableString *)carName NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpeakableString *carName;
+
+@end
+
+@class INGetCarPowerLevelStatusIntentResponse;
+
+/*!
+ @brief Protocol to declare support for handling an INGetCarPowerLevelStatusIntent 
+ @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(10.3), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@protocol INGetCarPowerLevelStatusIntentHandling <NSObject>
+
+@required
+
+/*!
+ @brief handling method
+
+ @abstract Execute the task represented by the INGetCarPowerLevelStatusIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  getCarPowerLevelStatusIntent The input intent
+ @param  completion The response handling block takes a INGetCarPowerLevelStatusIntentResponse containing the details of the result of having executed the intent
+
+ @see  INGetCarPowerLevelStatusIntentResponse
+ */
+
+- (void)handleGetCarPowerLevelStatus:(INGetCarPowerLevelStatusIntent *)intent
+                          completion:(void (^)(INGetCarPowerLevelStatusIntentResponse *response))completion NS_SWIFT_NAME(handle(getCarPowerLevelStatus:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  getCarPowerLevelStatusIntent The input intent
+ @param  completion The response block contains an INGetCarPowerLevelStatusIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INGetCarPowerLevelStatusIntentResponse
+
+ */
+
+- (void)confirmGetCarPowerLevelStatus:(INGetCarPowerLevelStatusIntent *)intent
+                           completion:(void (^)(INGetCarPowerLevelStatusIntentResponse *response))completion NS_SWIFT_NAME(confirm(getCarPowerLevelStatus:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  getCarPowerLevelStatusIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveCarNameForGetCarPowerLevelStatus:(INGetCarPowerLevelStatusIntent *)intent
+                                 withCompletion:(void (^)(INSpeakableStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveCarName(forGetCarPowerLevelStatus:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarPowerLevelStatusIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarPowerLevelStatusIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarPowerLevelStatusIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarPowerLevelStatusIntentResponse.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,41 @@
+//
+//  INGetCarPowerLevelStatusIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+typedef NS_ENUM(NSInteger, INGetCarPowerLevelStatusIntentResponseCode) {
+    INGetCarPowerLevelStatusIntentResponseCodeUnspecified = 0,
+    INGetCarPowerLevelStatusIntentResponseCodeReady,
+    INGetCarPowerLevelStatusIntentResponseCodeInProgress,
+    INGetCarPowerLevelStatusIntentResponseCodeSuccess,
+    INGetCarPowerLevelStatusIntentResponseCodeFailure,
+    INGetCarPowerLevelStatusIntentResponseCodeFailureRequiringAppLaunch,
+} API_AVAILABLE(ios(10.3), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.3), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INGetCarPowerLevelStatusIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INGetCarPowerLevelStatusIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INGetCarPowerLevelStatusIntentResponseCode code;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *fuelPercentRemaining NS_REFINED_FOR_SWIFT;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *chargePercentRemaining NS_REFINED_FOR_SWIFT;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSMeasurement<NSUnitLength *> *distanceRemaining;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRestaurantGuestIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRestaurantGuestIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRestaurantGuestIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRestaurantGuestIntent.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,59 @@
+//
+//  INGetRestaurantGuestIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+// This API requires you to work with Apple Maps before your application can use it. For information on how to get started, please go to MapsConnect.
+//
+// http://mapsconnect.apple.com/info/extensions
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(macosx)
+@interface INGetRestaurantGuestIntent : INIntent
+
+@end
+
+@class INGetRestaurantGuestIntentResponse;
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(macosx)
+@protocol INGetRestaurantGuestIntentHandling <NSObject>
+
+/*!
+ @brief handling method
+ 
+ @abstract Execute the task represented by the INGetRestaurantGuestIntent that's passed in
+ @discussion This method is called to actually execute the intent, the app must return a response for this intent and an NSUserActivity capturing the state that the app must be restored to at the end of handling this intent
+ 
+ @param  guestIntent The input intent
+ @param  completion The response handling block to invoke with the response to handling the intent.
+ 
+ @see  INGetRestaurantGuestIntentResponse
+ 
+ */
+- (void)handleGetRestaurantGuest:(INGetRestaurantGuestIntent *)intent completion:(void (^)(INGetRestaurantGuestIntentResponse *response))completion NS_SWIFT_NAME(handle(getRestaurantGuest:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion These methods are called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+ 
+ @param  guestIntent The input intent
+ @param  completion The response block contains an INGetRestaurantGuestIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+ 
+ @see INGetRestaurantGuestIntentResponse
+ 
+ */
+
+- (void)confirmGetRestaurantGuest:(INGetRestaurantGuestIntent *)guestIntent completion:(void (^)(INGetRestaurantGuestIntentResponse *response))completion NS_SWIFT_NAME(confirm(getRestaurantGuest:completion:));
+
+@end
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRestaurantGuestIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRestaurantGuestIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRestaurantGuestIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRestaurantGuestIntentResponse.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,34 @@
+//
+//  INGetRestaurantGuestIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+// This API requires you to work with Apple Maps before your application can use it. For information on how to get started, please go to MapsConnect.
+//
+// http://mapsconnect.apple.com/info/extensions
+
+#import <Intents/Intents.h>
+#import <Intents/INRestaurantGuest.h>
+#import <Intents/INRestaurantGuestDisplayPreferences.h>
+
+typedef NS_ENUM(NSInteger, INGetRestaurantGuestIntentResponseCode) {
+    INGetRestaurantGuestIntentResponseCodeSuccess,
+    INGetRestaurantGuestIntentResponseCodeFailure,
+};
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(macosx)
+@interface INGetRestaurantGuestIntentResponse : INIntentResponse
+
+- (instancetype)initWithCode:(INGetRestaurantGuestIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (copy, nullable, NS_NONATOMIC_IOSONLY) INRestaurantGuest *guest;
+@property (copy, nullable, NS_NONATOMIC_IOSONLY) INRestaurantGuestDisplayPreferences *guestDisplayPreferences;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INGetRestaurantGuestIntentResponseCode code;
+
+@end
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRideStatusIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRideStatusIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRideStatusIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRideStatusIntent.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,96 @@
+//
+//  INGetRideStatusIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INGetRideStatusIntent : INIntent
+
+- (instancetype)init NS_DESIGNATED_INITIALIZER;
+
+@end
+
+@class INGetRideStatusIntentResponse;
+
+@protocol INGetRideStatusIntentResponseObserver;
+
+/*!
+ @brief Protocol to declare support for handling an INGetRideStatusIntent 
+ @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@protocol INGetRideStatusIntentHandling <NSObject>
+
+@required
+
+/*!
+ @brief handling method
+
+ @abstract Execute the task represented by the INGetRideStatusIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  getRideStatusIntent The input intent
+ @param  completion The response handling block takes a INGetRideStatusIntentResponse containing the details of the result of having executed the intent
+
+ @see  INGetRideStatusIntentResponse
+ */
+
+- (void)handleGetRideStatus:(INGetRideStatusIntent *)intent
+                 completion:(void (^)(INGetRideStatusIntentResponse *response))completion NS_SWIFT_NAME(handle(getRideStatus:completion:));
+
+- (void)startSendingUpdatesForGetRideStatus:(INGetRideStatusIntent *)intent
+                                 toObserver:(id<INGetRideStatusIntentResponseObserver>)observer NS_SWIFT_NAME(startSendingUpdates(forGetRideStatus:to:));
+
+- (void)stopSendingUpdatesForGetRideStatus:(INGetRideStatusIntent *)intent NS_SWIFT_NAME(stopSendingUpdates(forGetRideStatus:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  getRideStatusIntent The input intent
+ @param  completion The response block contains an INGetRideStatusIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INGetRideStatusIntentResponse
+
+ */
+
+- (void)confirmGetRideStatus:(INGetRideStatusIntent *)intent
+                  completion:(void (^)(INGetRideStatusIntentResponse *response))completion NS_SWIFT_NAME(confirm(getRideStatus:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  getRideStatusIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+@end
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@protocol INGetRideStatusIntentResponseObserver <NSObject>
+
+- (void)getRideStatusResponseDidUpdate:(INGetRideStatusIntentResponse *)response NS_SWIFT_NAME(didUpdate(getRideStatus:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRideStatusIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRideStatusIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRideStatusIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRideStatusIntentResponse.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,41 @@
+//
+//  INGetRideStatusIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+@class INRideStatus;
+
+typedef NS_ENUM(NSInteger, INGetRideStatusIntentResponseCode) {
+    INGetRideStatusIntentResponseCodeUnspecified = 0,
+    INGetRideStatusIntentResponseCodeReady,
+    INGetRideStatusIntentResponseCodeInProgress,
+    INGetRideStatusIntentResponseCodeSuccess,
+    INGetRideStatusIntentResponseCodeFailure,
+    INGetRideStatusIntentResponseCodeFailureRequiringAppLaunch,
+    INGetRideStatusIntentResponseCodeFailureRequiringAppLaunchMustVerifyCredentials,
+    INGetRideStatusIntentResponseCodeFailureRequiringAppLaunchServiceTemporarilyUnavailable,
+} API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INGetRideStatusIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INGetRideStatusIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INGetRideStatusIntentResponseCode code;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INRideStatus *rideStatus;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetUserCurrentRestaurantReservationBookingsIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetUserCurrentRestaurantReservationBookingsIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetUserCurrentRestaurantReservationBookingsIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetUserCurrentRestaurantReservationBookingsIntent.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,83 @@
+//
+//  INGetUserCurrentRestaurantReservationBookingsIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+// This API requires you to work with Apple Maps before your application can use it. For information on how to get started, please go to MapsConnect.
+//
+// http://mapsconnect.apple.com/info/extensions
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+#import <Intents/INRestaurant.h>
+#import <Intents/INRestaurantResolutionResult.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(macosx)
+@interface INGetUserCurrentRestaurantReservationBookingsIntent : INIntent <NSCopying>
+
+@property (copy, nullable, NS_NONATOMIC_IOSONLY) INRestaurant *restaurant; // optional filter to just reservations at restaurant
+@property (copy, nullable, NS_NONATOMIC_IOSONLY) NSString *reservationIdentifier; // optional filter to reservation with exact ID
+
+@property (copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *maximumNumberOfResults; // if the caller has a preferred maximum number of results, one can optionally be specified. a nil here leaves it up to the extension
+@property (copy, nullable, NS_NONATOMIC_IOSONLY) NSDate *earliestBookingDateForResults; // specifies the earliest booking date desired for results, including dates in the past
+
+@end
+
+@class INGetUserCurrentRestaurantReservationBookingsIntentResponse;
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(macosx)
+@protocol INGetUserCurrentRestaurantReservationBookingsIntentHandling <NSObject>
+
+/*!
+ @brief handling method
+ 
+ @abstract Execute the task represented by the INGetUserCurrentRestaurantReservationBookingsIntent that's passed in
+ @discussion This method is called to actually execute the intent, the app must return a response for this intent and an NSUserActivity capturing the state that the app must be restored to at the end of handling this intent
+ 
+ @param  showCurrentBookingsIntent The input intent
+ @param  completion The response handling block to invoke with the response to handling the intent.
+ 
+ @see  INGetUserCurrentRestaurantReservationBookingsIntentResponse
+ 
+ */
+
+- (void)handleGetUserCurrentRestaurantReservationBookings:(INGetUserCurrentRestaurantReservationBookingsIntent *)intent completion:(void (^)(INGetUserCurrentRestaurantReservationBookingsIntentResponse *response))completion NS_SWIFT_NAME(handle(getUserCurrentRestaurantReservationBookings:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion These methods are called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+ 
+ @param  showCurrentBookingsIntent The input intent
+ @param  completion The response block contains an INGetUserCurrentRestaurantReservationBookingsIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+ 
+ @see INGetUserCurrentRestaurantReservationBookingsIntentResponse
+ 
+ */
+
+- (void)confirmGetUserCurrentRestaurantReservationBookings:(INGetUserCurrentRestaurantReservationBookingsIntent *)intent completion:(void (^)(INGetUserCurrentRestaurantReservationBookingsIntentResponse *response))completion NS_SWIFT_NAME(confirm(getUserCurrentRestaurantReservationBookings:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion These methods are called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+ 
+ @param  showCurrentBookingsIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+ 
+ @see INGetUserCurrentRestaurantReservationBookingsIntentResponse
+ 
+ */
+
+- (void)resolveRestaurantForGetUserCurrentRestaurantReservationBookings:(INGetUserCurrentRestaurantReservationBookingsIntent *)intent withCompletion:(void(^)(INRestaurantResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveRestaurant(for:completion:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetUserCurrentRestaurantReservationBookingsIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetUserCurrentRestaurantReservationBookingsIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetUserCurrentRestaurantReservationBookingsIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetUserCurrentRestaurantReservationBookingsIntentResponse.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,34 @@
+//
+//  INGetUserCurrentRestaurantReservationBookingsIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+// This API requires you to work with Apple Maps before your application can use it. For information on how to get started, please go to MapsConnect.
+//
+// http://mapsconnect.apple.com/info/extensions
+
+#import <Intents/INIntentResponse.h>
+#import <Intents/INRestaurantReservationUserBooking.h>
+
+typedef NS_ENUM(NSInteger, INGetUserCurrentRestaurantReservationBookingsIntentResponseCode) {
+    INGetUserCurrentRestaurantReservationBookingsIntentResponseCodeSuccess,
+    INGetUserCurrentRestaurantReservationBookingsIntentResponseCodeFailure,
+    INGetUserCurrentRestaurantReservationBookingsIntentResponseCodeFailureRequestUnsatisfiable,
+    INGetUserCurrentRestaurantReservationBookingsIntentResponseCodeUnspecified
+};
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(macosx)
+@interface INGetUserCurrentRestaurantReservationBookingsIntentResponse : INIntentResponse
+
+- (instancetype)initWithUserCurrentBookings:(NSArray<INRestaurantReservationUserBooking *> *)userCurrentBookings code:(INGetUserCurrentRestaurantReservationBookingsIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INGetUserCurrentRestaurantReservationBookingsIntentResponseCode code;
+
+@property (copy, NS_NONATOMIC_IOSONLY) NSArray<INRestaurantReservationUserBooking *> *userCurrentBookings;
+
+@end
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INImage.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INImage.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INImage.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INImage.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,23 @@
+//
+//  INImage.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+@class NSData;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+@interface INImage : NSObject <NSCopying, NSSecureCoding>
+
++ (instancetype)imageNamed:(NSString *)name;
++ (instancetype)imageWithImageData:(NSData *)imageData;
++ (instancetype)imageWithURL:(NSURL *)URL;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntegerResolutionResult.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntegerResolutionResult.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntegerResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntegerResolutionResult.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,24 @@
+//
+//  INIntegerResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
+@interface INIntegerResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given integer. The resolvedValue can be different than the original integer. This allows app extensions to apply business logic constraints. For example, the extension could constrain the value to some maximum.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedValue:(NSInteger)resolvedValue NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to confirm if this is the integer value with which the user wants to continue.
++ (instancetype)confirmationRequiredWithValueToConfirm:(nullable NSNumber *)valueToConfirm NS_REFINED_FOR_SWIFT;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntent.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,21 @@
+//
+//  INIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+@interface INIntent : NSObject <NSCopying, NSSecureCoding>
+
+// Returns the identifier of the receiver.
+// Could be used to keep track of the entire transaction for resolve, confirm and handleIntent
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *identifier;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,39 @@
+//
+//  INIntentErrors.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <Intents/IntentsDefines.h>
+
+INTENTS_EXTERN NSString * const INIntentErrorDomain API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2));
+
+typedef NS_ENUM(NSInteger, INIntentErrorCode) {
+    // Interactions
+    INIntentErrorInteractionOperationNotSupported = 1900,
+    INIntentErrorDonatingInteraction = 1901,
+    INIntentErrorDeletingAllInteractions = 1902,
+    INIntentErrorDeletingInteractionWithIdentifiers = 1903,
+    INIntentErrorDeletingInteractionWithGroupIdentifier = 1904,
+    
+    // Extension discovery / info plist validation
+    INIntentErrorIntentSupportedByMultipleExtension = 2001,
+    INIntentErrorRestrictedIntentsNotSupportedByExtension = 2002,
+    INIntentErrorNoHandlerProvidedForIntent = 2003,
+    INIntentErrorInvalidIntentName = 2004,
+    
+    // Requests
+    INIntentErrorRequestTimedOut = 3001,
+    
+    // User Vocabulary Sync
+    INIntentErrorInvalidUserVocabularyFileLocation = 4000,
+    
+    // Extension connection
+    INIntentErrorExtensionLaunchingTimeout = 5000,
+    INIntentErrorExtensionBringUpFailed = 5001,
+    
+    
+} API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2));
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentHandlerProviding.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentHandlerProviding.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentHandlerProviding.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentHandlerProviding.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,21 @@
+//
+//  INIntentHandlerProviding.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+@class INIntent;
+
+NS_ASSUME_NONNULL_BEGIN
+
+@protocol INIntentHandlerProviding <NSObject>
+
+// Override this function to provide classes other than the extension's principal class to handle a given intent
+- (nullable id)handlerForIntent:(INIntent *)intent;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentIdentifiers.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentIdentifiers.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentIdentifiers.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentIdentifiers.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,85 @@
+//
+//  INIntentIdentifiers.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <Intents/IntentsDefines.h>
+
+// Identifier for INStartAudioCallIntent class.
+INTENTS_EXTERN NSString *const INStartAudioCallIntentIdentifier API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2));
+
+// Identifier for INStartVideoCallIntent class.
+INTENTS_EXTERN NSString *const INStartVideoCallIntentIdentifier API_AVAILABLE(macosx(10.12), ios(10.0)) API_UNAVAILABLE(watchos);
+
+// Identifier for INSearchCallHistoryIntent class.
+INTENTS_EXTERN NSString *const INSearchCallHistoryIntentIdentifier API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2));
+
+// Identifier for INSetAudioSourceInCarIntent class.
+INTENTS_EXTERN NSString *const INSetAudioSourceInCarIntentIdentifier API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx, watchos);
+
+// Identifier for INSetClimateSettingsInCarIntent class.
+INTENTS_EXTERN NSString *const INSetClimateSettingsInCarIntentIdentifier API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx, watchos);
+
+// Identifier for INSetDefrosterSettingsInCarIntent class.
+INTENTS_EXTERN NSString *const INSetDefrosterSettingsInCarIntentIdentifier API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx, watchos);
+
+// Identifier for INSetSeatSettingsInCarIntent class.
+INTENTS_EXTERN NSString *const INSetSeatSettingsInCarIntentIdentifier API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx, watchos);
+
+// Identifier for INSetProfileInCarIntent class.
+INTENTS_EXTERN NSString *const INSetProfileInCarIntentIdentifier API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx, watchos);
+
+// Identifier for INSaveProfileInCarIntent class.
+INTENTS_EXTERN NSString *const INSaveProfileInCarIntentIdentifier API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx, watchos);
+
+// Identifier for INStartWorkoutIntent class.
+INTENTS_EXTERN NSString *const INStartWorkoutIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+// Identifier for INPauseWorkoutIntent class.
+INTENTS_EXTERN NSString *const INPauseWorkoutIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+// Identifier for INEndWorkoutIntent class.
+INTENTS_EXTERN NSString *const INEndWorkoutIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+// Identifier for INCancelWorkoutIntent class.
+INTENTS_EXTERN NSString *const INCancelWorkoutIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+// Identifier for INResumeWorkoutIntent class.
+INTENTS_EXTERN NSString *const INResumeWorkoutIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+// Identifier for INSetRadioStationIntent class.
+INTENTS_EXTERN NSString *const INSetRadioStationIntentIdentifier API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx, watchos);
+
+// Identifier for INSendMessageIntent class.
+INTENTS_EXTERN NSString *const INSendMessageIntentIdentifier API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2));
+
+// Identifier for INSearchForMessagesIntent class.
+INTENTS_EXTERN NSString *const INSearchForMessagesIntentIdentifier API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2));
+
+// Identifier for INSetMessageAttributeIntent class.
+INTENTS_EXTERN NSString *const INSetMessageAttributeIntentIdentifier API_AVAILABLE(macosx(10.12), ios(10.0)) API_UNAVAILABLE(watchos);
+
+// Identifier for INSendPaymentIntent class.
+INTENTS_EXTERN NSString *const INSendPaymentIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+// Identifier for INRequestPaymentIntent class.
+INTENTS_EXTERN NSString *const INRequestPaymentIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+// Identifier for INSearchForPhotosIntent class.
+INTENTS_EXTERN NSString *const INSearchForPhotosIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+// Identifier for INStartPhotoPlaybackIntent class.
+INTENTS_EXTERN NSString *const INStartPhotoPlaybackIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+// Identifier for INListRideOptionsIntent class.
+INTENTS_EXTERN NSString *const INListRideOptionsIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+// Identifier for INRequestRideIntent class.
+INTENTS_EXTERN NSString *const INRequestRideIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+// Identifier for INGetRideStatusIntent class.
+INTENTS_EXTERN NSString *const INGetRideStatusIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResolutionResult.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResolutionResult.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResolutionResult.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,31 @@
+//
+//  INIntentResolution.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+@interface INIntentResolutionResult<ObjectType> : NSObject
+
+- (instancetype)init NS_UNAVAILABLE;
+
+// This result is to tell Siri that the user must provide a non-nil value for this parameter in order to continue
++ (instancetype)needsValue NS_SWIFT_NAME(needsValue());
+
+// This result is to tell Siri to continue whether or the user has provided a value for this parameter
++ (instancetype)notRequired NS_SWIFT_NAME(notRequired());
+
+// This result is for informing Siri that this value is unsupported
++ (instancetype)unsupported NS_SWIFT_NAME(unsupported());
+
+// This result is for informing Siri that it should take over the resolution for this parameter
++ (instancetype)callerToResolve NS_SWIFT_NAME(callerToResolve());
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponse.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,21 @@
+//
+//  INIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+@interface INIntentResponse : NSObject <NSCopying, NSSecureCoding>
+
+// This user activity will be used to launch the containing application when host application finds appropriate or when users request so.
+// The containing application should implement the continuity app delegate method(s) to consume this user activity.
+@property (copy, readonly, nullable, NS_NONATOMIC_IOSONLY) NSUserActivity *userActivity;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponses.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponses.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponses.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponses.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,53 @@
+//
+//  INIntentResponses.h
+//  Intent Responses
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+// Calls Intent Responses
+#import <Intents/INStartAudioCallIntentResponse.h>
+#import <Intents/INStartVideoCallIntentResponse.h>
+#import <Intents/INSearchCallHistoryIntentResponse.h>
+
+// CarPlay Intent Responses
+#import <Intents/INActivateCarSignalIntentResponse.h>
+#import <Intents/INGetCarLockStatusIntentResponse.h>
+#import <Intents/INGetCarPowerLevelStatusIntentResponse.h>
+#import <Intents/INSaveProfileInCarIntentResponse.h>
+#import <Intents/INSetAudioSourceInCarIntentResponse.h>
+#import <Intents/INSetCarLockStatusIntentResponse.h>
+#import <Intents/INSetClimateSettingsInCarIntentResponse.h>
+#import <Intents/INSetDefrosterSettingsInCarIntentResponse.h>
+#import <Intents/INSetProfileInCarIntentResponse.h>
+#import <Intents/INSetSeatSettingsInCarIntentResponse.h>
+
+// Messages Intent Responses
+#import <Intents/INSendMessageIntentResponse.h>
+#import <Intents/INSearchForMessagesIntentResponse.h>
+#import <Intents/INSetMessageAttributeIntentResponse.h>
+
+// Radio Intent Responses
+#import <Intents/INSetRadioStationIntentResponse.h>
+
+// Payments Intent Responses
+#import <Intents/INSendPaymentIntentResponse.h>
+#import <Intents/INRequestPaymentIntentResponse.h>
+#import <Intents/INPayBillIntentResponse.h>
+#import <Intents/INSearchForBillsIntentResponse.h>
+
+// Photos Intent Responses
+#import <Intents/INSearchForPhotosIntentResponse.h>
+#import <Intents/INStartPhotoPlaybackIntentResponse.h>
+
+// Ridesharing Intent Responses
+#import <Intents/INListRideOptionsIntentResponse.h>
+#import <Intents/INRequestRideIntentResponse.h>
+#import <Intents/INGetRideStatusIntentResponse.h>
+
+// Workouts Intent Responses
+#import <Intents/INStartWorkoutIntentResponse.h>
+#import <Intents/INPauseWorkoutIntentResponse.h>
+#import <Intents/INEndWorkoutIntentResponse.h>
+#import <Intents/INCancelWorkoutIntentResponse.h>
+#import <Intents/INResumeWorkoutIntentResponse.h>
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentRestaurantReservation.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentRestaurantReservation.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentRestaurantReservation.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentRestaurantReservation.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,27 @@
+//
+//  INIntentRestaurantReservation.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+// This API requires you to work with Apple Maps before your application can use it. For information on how to get started, please go to MapsConnect.
+//
+// http://mapsconnect.apple.com/info/extensions
+
+#import <Intents/INRestaurantGuest.h>
+#import <Intents/INTermsAndConditions.h>
+#import <Intents/INRestaurantGuestDisplayPreferences.h>
+#import <Intents/INRestaurantReservationBooking.h>
+#import <Intents/INRestaurantReservationUserBooking.h>
+#import <Intents/INBookRestaurantReservationIntent.h>
+#import <Intents/INGetAvailableRestaurantReservationBookingsIntent.h>
+#import <Intents/INGetUserCurrentRestaurantReservationBookingsIntent.h>
+#import <Intents/INGetAvailableRestaurantReservationBookingDefaultsIntent.h>
+#import <Intents/INBookRestaurantReservationIntentResponse.h>
+#import <Intents/INGetAvailableRestaurantReservationBookingsIntentResponse.h>
+#import <Intents/INGetUserCurrentRestaurantReservationBookingsIntentResponse.h>
+#import <Intents/INGetAvailableRestaurantReservationBookingDefaultsIntentResponse.h>
+#import <Intents/INRestaurant.h>
+#import <Intents/INRestaurantOffer.h>
+#import <Intents/INGetRestaurantGuestIntent.h>
+#import <Intents/INGetRestaurantGuestIntentResponse.h>
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntents.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntents.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntents.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntents.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,53 @@
+//
+//  INIntents.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+// Calls Intents
+#import <Intents/INStartAudioCallIntent.h>
+#import <Intents/INStartVideoCallIntent.h>
+#import <Intents/INSearchCallHistoryIntent.h>
+
+// CarPlay Intents
+#import <Intents/INSetAudioSourceInCarIntent.h>
+#import <Intents/INActivateCarSignalIntent.h>
+#import <Intents/INGetCarLockStatusIntent.h>
+#import <Intents/INGetCarPowerLevelStatusIntent.h>
+#import <Intents/INSaveProfileInCarIntent.h>
+#import <Intents/INSetCarLockStatusIntent.h>
+#import <Intents/INSetClimateSettingsInCarIntent.h>
+#import <Intents/INSetDefrosterSettingsInCarIntent.h>
+#import <Intents/INSetProfileInCarIntent.h>
+#import <Intents/INSetSeatSettingsInCarIntent.h>
+
+// Messages Intents
+#import <Intents/INSendMessageIntent.h>
+#import <Intents/INSearchForMessagesIntent.h>
+#import <Intents/INSetMessageAttributeIntent.h>
+
+// Radio Intents
+#import <Intents/INSetRadioStationIntent.h>
+
+// Payments Intents
+#import <Intents/INSendPaymentIntent.h>
+#import <Intents/INRequestPaymentIntent.h>
+#import <Intents/INPayBillIntent.h>
+#import <Intents/INSearchForBillsIntent.h>
+
+// Photos Intents
+#import <Intents/INSearchForPhotosIntent.h>
+#import <Intents/INStartPhotoPlaybackIntent.h>
+
+// Ridesharing Intents
+#import <Intents/INListRideOptionsIntent.h>
+#import <Intents/INRequestRideIntent.h>
+#import <Intents/INGetRideStatusIntent.h>
+
+// Workouts Intents
+#import <Intents/INStartWorkoutIntent.h>
+#import <Intents/INPauseWorkoutIntent.h>
+#import <Intents/INEndWorkoutIntent.h>
+#import <Intents/INCancelWorkoutIntent.h>
+#import <Intents/INResumeWorkoutIntent.h>
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INInteraction.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INInteraction.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INInteraction.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INInteraction.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,76 @@
+//
+//  INInteraction.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+@class INIntent;
+@class INIntentResponse;
+
+typedef NS_ENUM(NSInteger, INIntentHandlingStatus) {
+    INIntentHandlingStatusUnspecified = 0,
+    INIntentHandlingStatusReady,
+    INIntentHandlingStatusInProgress,
+    INIntentHandlingStatusSuccess,
+    INIntentHandlingStatusFailure,
+    INIntentHandlingStatusDeferredToApplication,
+} API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2));
+
+typedef NS_ENUM(NSInteger, INInteractionDirection) {
+    INInteractionDirectionUnspecified = 0,
+    INInteractionDirectionOutgoing,
+    INInteractionDirectionIncoming,
+} API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2));
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*
+ An app can use an INInteraction to donate an action (represented as an intent) and its state to the system.
+
+ The system may also launch the app with an NSUserActivity containing an INInteraction such that the app can perform the action if it chooses.
+*/
+
+API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+@interface INInteraction : NSObject <NSSecureCoding, NSCopying>
+
+- (instancetype)init NS_UNAVAILABLE;
+- (instancetype)initWithIntent:(INIntent *)intent response:(nullable INIntentResponse *)response NS_DESIGNATED_INITIALIZER;
+
+// donate this interaction to the system
+- (void)donateInteractionWithCompletion:(void(^_Nullable)(NSError * _Nullable error))completion NS_SWIFT_NAME(donate(completion:));
+
+// delete all the interactions ever donated by the calling app
++ (void)deleteAllInteractionsWithCompletion:(void (^_Nullable)(NSError * _Nullable error))completion NS_SWIFT_NAME(deleteAll(completion:));
+
+// delete the interactions with the specified identifiers that were donated by this app
++ (void)deleteInteractionsWithIdentifiers:(nonnull NSArray<NSString *> *)identifiers completion:(void(^_Nullable)(NSError * _Nullable error))completion NS_SWIFT_NAME(delete(with:completion:));
+
+// delete this app's interactions with the specified group identifier
++ (void)deleteInteractionsWithGroupIdentifier:(nonnull NSString *)groupIdentifier completion:(void(^_Nullable)(NSError * _Nullable error))completion NS_SWIFT_NAME(delete(with:completion:));
+
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) INIntent *intent;
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INIntentResponse *intentResponse;
+
+// Indicates the state of execution of the intent
+// This is consistent with the response state of the intentResponse, if specified
+@property (readonly, NS_NONATOMIC_IOSONLY) INIntentHandlingStatus intentHandlingStatus;
+
+// Indicates the direction of the interaction
+@property (assign, NS_NONATOMIC_IOSONLY) INInteractionDirection direction;
+
+// The time the interaction started/occurred and its duration. The app can override with their own timestamp but it defaults to the time of creation of this interaction object
+@property (copy, nullable, NS_NONATOMIC_IOSONLY) NSDateInterval *dateInterval;
+
+// A unique identifier for the interaction. It defaults to a globally unique identifier.
+// The app can override with their own identifier that is unique in the app's domain
+@property (copy, NS_NONATOMIC_IOSONLY) NSString *identifier;
+
+// A user-defined identifier for the interaction group, this is handy during deletion time
+@property (copy, nullable, NS_NONATOMIC_IOSONLY) NSString *groupIdentifier;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INListRideOptionsIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INListRideOptionsIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INListRideOptionsIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INListRideOptionsIntent.h	2017-01-13 03:41:34.000000000 -0500
@@ -0,0 +1,95 @@
+//
+//  INListRideOptionsIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+@class CLPlacemark;
+@class INPlacemarkResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INListRideOptionsIntent : INIntent
+
+- (instancetype)initWithPickupLocation:(nullable CLPlacemark *)pickupLocation
+                       dropOffLocation:(nullable CLPlacemark *)dropOffLocation NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) CLPlacemark *pickupLocation;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) CLPlacemark *dropOffLocation;
+
+@end
+
+@class INListRideOptionsIntentResponse;
+
+/*!
+ @brief Protocol to declare support for handling an INListRideOptionsIntent 
+ @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@protocol INListRideOptionsIntentHandling <NSObject>
+
+@required
+
+/*!
+ @brief handling method
+
+ @abstract Execute the task represented by the INListRideOptionsIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  listRideOptionsIntent The input intent
+ @param  completion The response handling block takes a INListRideOptionsIntentResponse containing the details of the result of having executed the intent
+
+ @see  INListRideOptionsIntentResponse
+ */
+
+- (void)handleListRideOptions:(INListRideOptionsIntent *)intent
+                   completion:(void (^)(INListRideOptionsIntentResponse *response))completion NS_SWIFT_NAME(handle(listRideOptions:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  listRideOptionsIntent The input intent
+ @param  completion The response block contains an INListRideOptionsIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INListRideOptionsIntentResponse
+
+ */
+
+- (void)confirmListRideOptions:(INListRideOptionsIntent *)intent
+                    completion:(void (^)(INListRideOptionsIntentResponse *response))completion NS_SWIFT_NAME(confirm(listRideOptions:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  listRideOptionsIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolvePickupLocationForListRideOptions:(INListRideOptionsIntent *)intent
+                                 withCompletion:(void (^)(INPlacemarkResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolvePickupLocation(forListRideOptions:with:));
+
+- (void)resolveDropOffLocationForListRideOptions:(INListRideOptionsIntent *)intent
+                                  withCompletion:(void (^)(INPlacemarkResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveDropOffLocation(forListRideOptions:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INListRideOptionsIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INListRideOptionsIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INListRideOptionsIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INListRideOptionsIntentResponse.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,48 @@
+//
+//  INListRideOptionsIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+@class INRideOption;
+@class INPaymentMethod;
+
+typedef NS_ENUM(NSInteger, INListRideOptionsIntentResponseCode) {
+    INListRideOptionsIntentResponseCodeUnspecified = 0,
+    INListRideOptionsIntentResponseCodeReady,
+    INListRideOptionsIntentResponseCodeInProgress,
+    INListRideOptionsIntentResponseCodeSuccess,
+    INListRideOptionsIntentResponseCodeFailure,
+    INListRideOptionsIntentResponseCodeFailureRequiringAppLaunch,
+    INListRideOptionsIntentResponseCodeFailureRequiringAppLaunchMustVerifyCredentials,
+    INListRideOptionsIntentResponseCodeFailureRequiringAppLaunchNoServiceInArea,
+    INListRideOptionsIntentResponseCodeFailureRequiringAppLaunchServiceTemporarilyUnavailable,
+    INListRideOptionsIntentResponseCodeFailureRequiringAppLaunchPreviousRideNeedsCompletion,
+} API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INListRideOptionsIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INListRideOptionsIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INListRideOptionsIntentResponseCode code;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INRideOption *> *rideOptions;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INPaymentMethod *> *paymentMethods;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSDate *expirationDate;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessage.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessage.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessage.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessage.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,37 @@
+//
+//  INMessage.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+@class INPerson;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+@interface INMessage : NSObject <NSCopying, NSSecureCoding>
+
+- (id)init NS_UNAVAILABLE;
+
+- (instancetype)initWithIdentifier:(NSString *)identifier
+                           content:(nullable NSString *)content
+                          dateSent:(nullable NSDate *)dateSent
+                            sender:(nullable INPerson *)sender
+                        recipients:(nullable NSArray<INPerson *> *)recipients NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *identifier;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *content;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSDate *dateSent;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INPerson *sender;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INPerson *> *recipients;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttribute.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttribute.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttribute.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttribute.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,22 @@
+//
+//  INMessageAttribute.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INMessageAttribute_h
+#define INMessageAttribute_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_ENUM(NSInteger, INMessageAttribute) {
+    INMessageAttributeUnknown = 0,
+    INMessageAttributeRead,
+    INMessageAttributeUnread,
+    INMessageAttributeFlagged,
+    INMessageAttributeUnflagged,
+} API_AVAILABLE(ios(10.0), watchos(3.2));
+
+#endif // INMessageAttribute_h
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttributeOptions.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttributeOptions.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttributeOptions.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttributeOptions.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,21 @@
+//
+//  INMessageAttributeOptions.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INMessageAttributeOptions_h
+#define INMessageAttributeOptions_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_OPTIONS(NSUInteger, INMessageAttributeOptions) {
+    INMessageAttributeOptionRead = (1UL << 0),
+    INMessageAttributeOptionUnread = (1UL << 1),
+    INMessageAttributeOptionFlagged = (1UL << 2),
+    INMessageAttributeOptionUnflagged = (1UL << 3),
+} API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2));
+
+#endif // INMessageAttributeOptions_h
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttributeOptionsResolutionResult.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttributeOptionsResolutionResult.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttributeOptionsResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttributeOptionsResolutionResult.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,26 @@
+//
+//  INMessageAttributeOptionsResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INMessageAttributeOptions.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+@interface INMessageAttributeOptionsResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given INMessageAttributeOptions. The resolvedValue can be different than the original INMessageAttributeOptions. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedValue:(INMessageAttributeOptions)resolvedValue NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
++ (instancetype)confirmationRequiredWithValueToConfirm:(INMessageAttributeOptions)valueToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttributeResolutionResult.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttributeResolutionResult.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttributeResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttributeResolutionResult.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,26 @@
+//
+//  INMessageAttributeResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INMessageAttribute.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+@interface INMessageAttributeResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given INMessageAttribute. The resolvedValue can be different than the original INMessageAttribute. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedValue:(INMessageAttribute)resolvedValue NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
++ (instancetype)confirmationRequiredWithValueToConfirm:(INMessageAttribute)valueToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPauseWorkoutIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPauseWorkoutIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPauseWorkoutIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPauseWorkoutIntent.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,90 @@
+//
+//  INPauseWorkoutIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+@class INSpeakableString;
+@class INSpeakableStringResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INPauseWorkoutIntent : INIntent
+
+// Designated initializer. The `workoutName` can use `INWorkoutNameIdentifier` as its `identifier` parameter.
+- (instancetype)initWithWorkoutName:(nullable INSpeakableString *)workoutName NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpeakableString *workoutName;
+
+@end
+
+@class INPauseWorkoutIntentResponse;
+
+/*!
+ @brief Protocol to declare support for handling an INPauseWorkoutIntent 
+ @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@protocol INPauseWorkoutIntentHandling <NSObject>
+
+@required
+
+/*!
+ @brief handling method
+
+ @abstract Execute the task represented by the INPauseWorkoutIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  pauseWorkoutIntent The input intent
+ @param  completion The response handling block takes a INPauseWorkoutIntentResponse containing the details of the result of having executed the intent
+
+ @see  INPauseWorkoutIntentResponse
+ */
+
+- (void)handlePauseWorkout:(INPauseWorkoutIntent *)intent
+                completion:(void (^)(INPauseWorkoutIntentResponse *response))completion NS_SWIFT_NAME(handle(pauseWorkout:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  pauseWorkoutIntent The input intent
+ @param  completion The response block contains an INPauseWorkoutIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INPauseWorkoutIntentResponse
+
+ */
+
+- (void)confirmPauseWorkout:(INPauseWorkoutIntent *)intent
+                 completion:(void (^)(INPauseWorkoutIntentResponse *response))completion NS_SWIFT_NAME(confirm(pauseWorkout:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  pauseWorkoutIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveWorkoutNameForPauseWorkout:(INPauseWorkoutIntent *)intent
+                           withCompletion:(void (^)(INSpeakableStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveWorkoutName(forPauseWorkout:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPauseWorkoutIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPauseWorkoutIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPauseWorkoutIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPauseWorkoutIntentResponse.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,35 @@
+//
+//  INPauseWorkoutIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+typedef NS_ENUM(NSInteger, INPauseWorkoutIntentResponseCode) {
+    INPauseWorkoutIntentResponseCodeUnspecified = 0,
+    INPauseWorkoutIntentResponseCodeReady,
+    INPauseWorkoutIntentResponseCodeContinueInApp,
+    INPauseWorkoutIntentResponseCodeFailure,
+    INPauseWorkoutIntentResponseCodeFailureRequiringAppLaunch,
+    INPauseWorkoutIntentResponseCodeFailureNoMatchingWorkout,
+} API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INPauseWorkoutIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INPauseWorkoutIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INPauseWorkoutIntentResponseCode code;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPayBillIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPayBillIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPayBillIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPayBillIntent.h	2017-01-12 19:58:55.000000000 -0500
@@ -0,0 +1,135 @@
+//
+//  INPayBillIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INBillType.h>
+
+@class INBillPayee;
+@class INBillPayeeResolutionResult;
+@class INPaymentAccount;
+@class INPaymentAccountResolutionResult;
+@class INPaymentAmount;
+@class INPaymentAmountResolutionResult;
+@class INDateComponentsRange;
+@class INDateComponentsRangeResolutionResult;
+@class INStringResolutionResult;
+@class INBillTypeResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.3), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INPayBillIntent : INIntent
+
+- (instancetype)initWithBillPayee:(nullable INBillPayee *)billPayee
+                      fromAccount:(nullable INPaymentAccount *)fromAccount
+                transactionAmount:(nullable INPaymentAmount *)transactionAmount
+         transactionScheduledDate:(nullable INDateComponentsRange *)transactionScheduledDate
+                  transactionNote:(nullable NSString *)transactionNote
+                         billType:(INBillType)billType
+                          dueDate:(nullable INDateComponentsRange *)dueDate NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INBillPayee *billPayee;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INPaymentAccount *fromAccount;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INPaymentAmount *transactionAmount;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INDateComponentsRange *transactionScheduledDate;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *transactionNote;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INBillType billType;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INDateComponentsRange *dueDate;
+
+@end
+
+@class INPayBillIntentResponse;
+
+/*!
+ @brief Protocol to declare support for handling an INPayBillIntent 
+ @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(10.3), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@protocol INPayBillIntentHandling <NSObject>
+
+@required
+
+/*!
+ @brief handling method
+
+ @abstract Execute the task represented by the INPayBillIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  payBillIntent The input intent
+ @param  completion The response handling block takes a INPayBillIntentResponse containing the details of the result of having executed the intent
+
+ @see  INPayBillIntentResponse
+ */
+
+- (void)handlePayBill:(INPayBillIntent *)intent
+           completion:(void (^)(INPayBillIntentResponse *response))completion NS_SWIFT_NAME(handle(payBill:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  payBillIntent The input intent
+ @param  completion The response block contains an INPayBillIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INPayBillIntentResponse
+
+ */
+
+- (void)confirmPayBill:(INPayBillIntent *)intent
+            completion:(void (^)(INPayBillIntentResponse *response))completion NS_SWIFT_NAME(confirm(payBill:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  payBillIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveBillPayeeForPayBill:(INPayBillIntent *)intent
+                    withCompletion:(void (^)(INBillPayeeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveBillPayee(forPayBill:with:));
+
+- (void)resolveFromAccountForPayBill:(INPayBillIntent *)intent
+                      withCompletion:(void (^)(INPaymentAccountResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveFromAccount(forPayBill:with:));
+
+- (void)resolveTransactionAmountForPayBill:(INPayBillIntent *)intent
+                            withCompletion:(void (^)(INPaymentAmountResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveTransactionAmount(forPayBill:with:));
+
+- (void)resolveTransactionScheduledDateForPayBill:(INPayBillIntent *)intent
+                                   withCompletion:(void (^)(INDateComponentsRangeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveTransactionScheduledDate(forPayBill:with:));
+
+- (void)resolveTransactionNoteForPayBill:(INPayBillIntent *)intent
+                          withCompletion:(void (^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveTransactionNote(forPayBill:with:));
+
+- (void)resolveBillTypeForPayBill:(INPayBillIntent *)intent
+                   withCompletion:(void (^)(INBillTypeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveBillType(forPayBill:with:));
+
+- (void)resolveDueDateForPayBill:(INPayBillIntent *)intent
+                  withCompletion:(void (^)(INDateComponentsRangeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveDueDate(forPayBill:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPayBillIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPayBillIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPayBillIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPayBillIntentResponse.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,52 @@
+//
+//  INPayBillIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+@class INPaymentAccount;
+@class INBillDetails;
+@class INPaymentAmount;
+@class INDateComponentsRange;
+
+typedef NS_ENUM(NSInteger, INPayBillIntentResponseCode) {
+    INPayBillIntentResponseCodeUnspecified = 0,
+    INPayBillIntentResponseCodeReady,
+    INPayBillIntentResponseCodeInProgress,
+    INPayBillIntentResponseCodeSuccess,
+    INPayBillIntentResponseCodeFailure,
+    INPayBillIntentResponseCodeFailureRequiringAppLaunch,
+    INPayBillIntentResponseCodeFailureCredentialsUnverified,
+    INPayBillIntentResponseCodeFailureInsufficientFunds,
+} API_AVAILABLE(ios(10.3), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.3), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INPayBillIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INPayBillIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INPayBillIntentResponseCode code;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INPaymentAccount *fromAccount;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INBillDetails *billDetails;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INPaymentAmount *transactionAmount;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INDateComponentsRange *transactionScheduledDate;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *transactionNote;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAccount.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAccount.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAccount.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAccount.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,40 @@
+//
+//  INPaymentAccount.h
+//  Intents
+//
+//  Created by Rohit Dasari on 11/16/16.
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <Intents/INAccountType.h>
+
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class INSpeakableString;
+
+API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
+@interface INPaymentAccount : NSObject <NSCopying, NSSecureCoding>
+
+- (id)init NS_UNAVAILABLE;
+
+- (nullable instancetype)initWithNickname:(INSpeakableString *)nickname
+                                   number:(nullable NSString *)accountNumber
+                              accountType:(INAccountType)accountType
+                         organizationName:(nullable INSpeakableString *)organizationName NS_DESIGNATED_INITIALIZER;
+
+// e.g. "Salary deposit account"
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpeakableString *nickname;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *accountNumber;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INAccountType accountType;
+
+// e.g. "Bank of Narnia"
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpeakableString *organizationName;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAccountResolutionResult.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAccountResolutionResult.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAccountResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAccountResolutionResult.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,29 @@
+//
+//  INPaymentAccountResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+@class INPaymentAccount;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.3), watchos(3.2))
+@interface INPaymentAccountResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given value. The resolvedValue can be different than the original value. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedValue:(INPaymentAccount *)resolvedValue NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to disambiguate between the provided currency amounts.
++ (instancetype)disambiguationWithPaymentAccountsToDisambiguate:(NSArray<INPaymentAccount *> *)valuesToDisambiguate NS_SWIFT_NAME(disambiguation(with:));
+
+// This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
++ (instancetype)confirmationRequiredWithPaymentAccountToConfirm:(nullable INPaymentAccount *)valueToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAmount.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAmount.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAmount.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAmount.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,29 @@
+//
+//  INPaymentAmount.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <Intents/INAmountType.h>
+
+@class INCurrencyAmount;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
+@interface INPaymentAmount : NSObject <NSCopying, NSSecureCoding>
+
+- (instancetype)init NS_UNAVAILABLE;
+
+- (instancetype)initWithAmountType:(INAmountType)amountType
+                            amount:(INCurrencyAmount *)amount NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INCurrencyAmount *amount;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INAmountType amountType;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAmountResolutionResult.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAmountResolutionResult.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAmountResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAmountResolutionResult.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,29 @@
+//
+//  INPaymentAmountResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+@class INPaymentAmount;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.3), watchos(3.2))
+@interface INPaymentAmountResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given value. The resolvedValue can be different than the original value. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedValue:(INPaymentAmount *)resolvedValue NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to disambiguate between the provided currency amounts.
++ (instancetype)disambiguationWithPaymentAmountsToDisambiguate:(NSArray<INPaymentAmount *> *)valuesToDisambiguate NS_SWIFT_NAME(disambiguation(with:));
+
+// This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
++ (instancetype)confirmationRequiredWithPaymentAmountToConfirm:(nullable INPaymentAmount *)valueToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentMethod.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentMethod.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentMethod.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentMethod.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,42 @@
+//
+//  INPaymentMethod.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <Intents/INPaymentMethodType.h>
+
+@class INImage;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
+@interface INPaymentMethod : NSObject <NSCopying, NSSecureCoding>
+
+- (instancetype)init NS_UNAVAILABLE;
+
+- (instancetype)initWithType:(INPaymentMethodType)type
+                        name:(nullable NSString *)name
+          identificationHint:(nullable NSString *)identificationHint
+                        icon:(nullable INImage *)icon NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INPaymentMethodType type;
+
+// The name of this payment method, e.g. "Flyover Rewards".
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *name;
+
+// The identification hint for this payment method, e.g. "(···· 1259)"
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *identificationHint;
+
+// An image that represents this payment method (e.g. the card's brand).
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INImage *icon;
+
+// This payment method represents Apple Pay. Its .type will be INPaymentMethodTypeApplePay. The .name, .identificationHint and .icon properties are not significant for this type of payment method.
++ (instancetype)applePayPaymentMethod;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentMethodType.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentMethodType.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentMethodType.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentMethodType.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,26 @@
+//
+//  INPaymentMethodType.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INPaymentMethodType_h
+#define INPaymentMethodType_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_ENUM(NSInteger, INPaymentMethodType) {
+    INPaymentMethodTypeUnknown = 0,
+    INPaymentMethodTypeChecking,
+    INPaymentMethodTypeSavings,
+    INPaymentMethodTypeBrokerage,
+    INPaymentMethodTypeDebit,
+    INPaymentMethodTypeCredit,
+    INPaymentMethodTypePrepaid,
+    INPaymentMethodTypeStore,
+    INPaymentMethodTypeApplePay,
+} API_AVAILABLE(ios(10.0), watchos(3.2));
+
+#endif // INPaymentMethodType_h
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentRecord.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentRecord.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentRecord.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentRecord.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,58 @@
+//
+//  INPaymentRecord.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <Intents/INPaymentStatus.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class INCurrencyAmount;
+@class INImage;
+@class INPaymentMethod;
+@class INPerson;
+
+API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
+@interface INPaymentRecord : NSObject <NSCopying, NSSecureCoding>
+
+- (id)init NS_UNAVAILABLE;
+
+- (nullable instancetype)initWithPayee:(nullable INPerson *)payee
+                                 payer:(nullable INPerson *)payer
+                        currencyAmount:(nullable INCurrencyAmount *)currencyAmount
+                         paymentMethod:(nullable INPaymentMethod *)paymentMethod
+                                  note:(nullable NSString *)note
+                                status:(INPaymentStatus)status
+                             feeAmount:(nullable INCurrencyAmount *)feeAmount NS_DESIGNATED_INITIALIZER;
+
+- (nullable instancetype)initWithPayee:(nullable INPerson *)payee
+                                 payer:(nullable INPerson *)payer
+                        currencyAmount:(nullable INCurrencyAmount *)currencyAmount
+                         paymentMethod:(nullable INPaymentMethod *)paymentMethod
+                                  note:(nullable NSString *)note
+                                status:(INPaymentStatus)status;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INPerson *payee;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INPerson *payer;
+
+// The currency amount of the payment being sent or received.
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INCurrencyAmount *currencyAmount;
+
+// The payment method being used.
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INPaymentMethod *paymentMethod;
+
+// Note of the payment being sent or received.
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *note;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INPaymentStatus status;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INCurrencyAmount *feeAmount;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentStatus.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentStatus.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentStatus.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentStatus.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,22 @@
+//
+//  INPaymentStatus.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INPaymentStatus_h
+#define INPaymentStatus_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_ENUM(NSInteger, INPaymentStatus) {
+    INPaymentStatusUnknown = 0,
+    INPaymentStatusPending,
+    INPaymentStatusCompleted,
+    INPaymentStatusCanceled,
+    INPaymentStatusFailed,
+} API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+#endif // INPaymentStatus_h
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentStatusResolutionResult.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentStatusResolutionResult.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentStatusResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentStatusResolutionResult.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,27 @@
+//
+//  INPaymentStatusResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INPaymentStatus.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INPaymentStatusResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given INPaymentStatus. The resolvedValue can be different than the original INPaymentStatus. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedValue:(INPaymentStatus)resolvedValue NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
++ (instancetype)confirmationRequiredWithValueToConfirm:(INPaymentStatus)valueToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson+SiriAdditions.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson+SiriAdditions.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson+SiriAdditions.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson+SiriAdditions.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,20 @@
+//
+//  INPerson+SiriAdditions.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INPerson.h>
+
+#import <Intents/INSpeakable.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface INPerson (SiriAdditions) <INSpeakable>
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INPerson *> *alternativeSiriMatches API_AVAILABLE(ios(10.3), watchos(3.2));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,76 @@
+//
+//  INPerson.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <Intents/INPersonRelationship.h>
+
+@class INImage;
+@class INPersonHandle;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+@interface INPerson : NSObject <NSCopying, NSSecureCoding>
+
+- (instancetype)init NS_UNAVAILABLE;
+
+- (instancetype)initWithPersonHandle:(INPersonHandle *)personHandle
+                      nameComponents:(nullable NSPersonNameComponents *)nameComponents
+                         displayName:(nullable NSString *)displayName
+                               image:(nullable INImage *)image
+                   contactIdentifier:(nullable NSString *)contactIdentifier
+                    customIdentifier:(nullable NSString *)customIdentifier NS_DESIGNATED_INITIALIZER;
+
+// The identity of the person in the application
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INPersonHandle *personHandle;
+
+// Returns the person's name components if this was initialized with them
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSPersonNameComponents *nameComponents;
+
+// This will return either the displayName if non-nil, else the formatted nameComponents, else the handle, else an empty string
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *displayName;
+
+// Returns an image for the person.
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INImage *image;
+
+// Reference to this person, if present in the system's Contacts store
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *contactIdentifier;
+
+// This property can be set to the app's identifier for this person
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *customIdentifier;
+
+// This person's relationship to the user
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INPersonRelationship relationship API_AVAILABLE(ios(10.2), macosx(10.12.2));
+
+@end
+
+typedef NS_ENUM(NSInteger, INPersonSuggestionType) {
+    INPersonSuggestionTypeSocialProfile = 1,
+    INPersonSuggestionTypeInstantMessageAddress
+};
+
+@interface INPerson (INInteraction)
+
+// If your application has other representations for the person's handle, you can supply it for INInteraction donation
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INPersonHandle *> *aliases;
+
+// What Contact property this INInteraction donation should be suggested as when this person is matched to a contact in the system's Contacts store.
+@property (readonly, NS_NONATOMIC_IOSONLY) INPersonSuggestionType suggestionType;
+
+- (instancetype)initWithPersonHandle:(INPersonHandle *)personHandle
+                      nameComponents:(nullable NSPersonNameComponents *)nameComponents
+                         displayName:(nullable NSString *)displayName
+                               image:(nullable INImage *)image
+                   contactIdentifier:(nullable NSString *)contactIdentifier
+                    customIdentifier:(nullable NSString *)customIdentifier
+                             aliases:(nullable NSArray<INPersonHandle *> *)aliases
+                      suggestionType:(INPersonSuggestionType)suggestionType;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonHandle.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonHandle.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonHandle.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonHandle.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,33 @@
+//
+//  INPersonHandle.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <Intents/INPersonHandleLabel.h>
+
+typedef NS_ENUM(NSInteger, INPersonHandleType) {
+    INPersonHandleTypeUnknown = 0,
+    INPersonHandleTypeEmailAddress,
+    INPersonHandleTypePhoneNumber,
+} API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2));
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+@interface INPersonHandle : NSObject <NSCopying, NSSecureCoding>
+
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *value;
+@property (readonly, NS_NONATOMIC_IOSONLY) INPersonHandleType type;
+@property (readonly, nullable, NS_NONATOMIC_IOSONLY) INPersonHandleLabel label API_AVAILABLE(ios(10.2), macosx(10.12.2));
+
+- (instancetype)init NS_UNAVAILABLE;
+- (instancetype)initWithValue:(NSString *)value type:(INPersonHandleType)type label:(nullable INPersonHandleLabel)label NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithValue:(NSString *)value type:(INPersonHandleType)type;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonHandleLabel.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonHandleLabel.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonHandleLabel.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonHandleLabel.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,21 @@
+//
+//  INPersonHandleLabel.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NSString *INPersonHandleLabel NS_EXTENSIBLE_STRING_ENUM;
+
+INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelHome NS_SWIFT_NAME(INPersonHandleLabel.home) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
+INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelWork NS_SWIFT_NAME(INPersonHandleLabel.work) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
+INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabeliPhone NS_SWIFT_NAME(INPersonHandleLabel.iPhone) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
+INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelMobile NS_SWIFT_NAME(INPersonHandleLabel.mobile) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
+INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelMain NS_SWIFT_NAME(INPersonHandleLabel.main) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
+INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelHomeFax NS_SWIFT_NAME(INPersonHandleLabel.homeFax) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
+INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelWorkFax NS_SWIFT_NAME(INPersonHandleLabel.workFax) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
+INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelPager NS_SWIFT_NAME(INPersonHandleLabel.pager) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
+INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelOther NS_SWIFT_NAME(INPersonHandleLabel.other) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonRelationship.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonRelationship.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonRelationship.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonRelationship.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,23 @@
+//
+//  INPersonRelationship.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NSString *INPersonRelationship NS_EXTENSIBLE_STRING_ENUM;
+
+INTENTS_EXTERN INPersonRelationship const INPersonRelationshipFather NS_SWIFT_NAME(INPersonRelationship.father) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
+INTENTS_EXTERN INPersonRelationship const INPersonRelationshipMother NS_SWIFT_NAME(INPersonRelationship.mother) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
+INTENTS_EXTERN INPersonRelationship const INPersonRelationshipParent NS_SWIFT_NAME(INPersonRelationship.parent) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
+INTENTS_EXTERN INPersonRelationship const INPersonRelationshipBrother NS_SWIFT_NAME(INPersonRelationship.brother) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
+INTENTS_EXTERN INPersonRelationship const INPersonRelationshipSister NS_SWIFT_NAME(INPersonRelationship.sister) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
+INTENTS_EXTERN INPersonRelationship const INPersonRelationshipChild NS_SWIFT_NAME(INPersonRelationship.child) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
+INTENTS_EXTERN INPersonRelationship const INPersonRelationshipFriend NS_SWIFT_NAME(INPersonRelationship.friend) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
+INTENTS_EXTERN INPersonRelationship const INPersonRelationshipSpouse NS_SWIFT_NAME(INPersonRelationship.spouse) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
+INTENTS_EXTERN INPersonRelationship const INPersonRelationshipPartner NS_SWIFT_NAME(INPersonRelationship.partner) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
+INTENTS_EXTERN INPersonRelationship const INPersonRelationshipAssistant NS_SWIFT_NAME(INPersonRelationship.assistant) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
+INTENTS_EXTERN INPersonRelationship const INPersonRelationshipManager NS_SWIFT_NAME(INPersonRelationship.manager) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonResolutionResult.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonResolutionResult.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonResolutionResult.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,29 @@
+//
+//  INPersonResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+@class INPerson;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+@interface INPersonResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given INPerson. The resolvedPerson can be different than the original INPerson. This allows app extensions to add and correct attributes of the INPerson. For example, an extension may add a nickname from the app.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedPerson:(INPerson *)resolvedPerson NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to disambiguate between the provided people.
++ (instancetype)disambiguationWithPeopleToDisambiguate:(NSArray<INPerson *> *)peopleToDisambiguate NS_SWIFT_NAME(disambiguation(with:));
+
+// This resolution result is to ask Siri to confirm if this is the person with which the user wants to continue.
++ (instancetype)confirmationRequiredWithPersonToConfirm:(nullable INPerson *)personToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPhotoAttributeOptions.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPhotoAttributeOptions.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPhotoAttributeOptions.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPhotoAttributeOptions.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,41 @@
+//
+//  INPhotoAttributeOptions.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INPhotoAttributeOptions_h
+#define INPhotoAttributeOptions_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_OPTIONS(NSUInteger, INPhotoAttributeOptions) {
+    INPhotoAttributeOptionPhoto = (1UL << 0),
+    INPhotoAttributeOptionVideo = (1UL << 1),
+    INPhotoAttributeOptionGIF = (1UL << 2),
+    INPhotoAttributeOptionFlash = (1UL << 3),
+    INPhotoAttributeOptionLandscapeOrientation = (1UL << 4),
+    INPhotoAttributeOptionPortraitOrientation = (1UL << 5),
+    INPhotoAttributeOptionFavorite = (1UL << 6),
+    INPhotoAttributeOptionSelfie = (1UL << 7),
+    INPhotoAttributeOptionFrontFacingCamera = (1UL << 8),
+    INPhotoAttributeOptionScreenshot = (1UL << 9),
+    INPhotoAttributeOptionBurstPhoto = (1UL << 10),
+    INPhotoAttributeOptionHDRPhoto = (1UL << 11),
+    INPhotoAttributeOptionSquarePhoto = (1UL << 12),
+    INPhotoAttributeOptionPanoramaPhoto = (1UL << 13),
+    INPhotoAttributeOptionTimeLapseVideo = (1UL << 14),
+    INPhotoAttributeOptionSlowMotionVideo = (1UL << 15),
+    INPhotoAttributeOptionNoirFilter = (1UL << 16),
+    INPhotoAttributeOptionChromeFilter = (1UL << 17),
+    INPhotoAttributeOptionInstantFilter = (1UL << 18),
+    INPhotoAttributeOptionTonalFilter = (1UL << 19),
+    INPhotoAttributeOptionTransferFilter = (1UL << 20),
+    INPhotoAttributeOptionMonoFilter = (1UL << 21),
+    INPhotoAttributeOptionFadeFilter = (1UL << 22),
+    INPhotoAttributeOptionProcessFilter = (1UL << 23),
+} API_AVAILABLE(ios(10.0), watchos(3.2));
+
+#endif // INPhotoAttributeOptions_h
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlacemarkResolutionResult.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlacemarkResolutionResult.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlacemarkResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlacemarkResolutionResult.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,30 @@
+//
+//  INPlacemarkResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+@class CLPlacemark;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+@interface INPlacemarkResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given CLPlacemark. The resolvedPlacemark can be different than the original CLPlacemark. This allows app extensions to dynamically fill-in details about the CLPlacemark, as appropriate. To make a new CLPlacemark, see <Intents/CLPlacemark+IntentsAdditions.h>. 
+// Use +notRequired to continue with a 'nil' value.
+
++ (instancetype)successWithResolvedPlacemark:(CLPlacemark *)resolvedPlacemark NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to disambiguate between the provided placemarks.
++ (instancetype)disambiguationWithPlacemarksToDisambiguate:(NSArray<CLPlacemark *> *)placemarksToDisambiguate NS_SWIFT_NAME(disambiguation(with:));
+
+// This resolution result is to ask Siri to confirm if this is the placemark with which the user wants to continue.
++ (instancetype)confirmationRequiredWithPlacemarkToConfirm:(nullable CLPlacemark *)placemarkToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPreferences.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPreferences.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPreferences.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPreferences.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,21 @@
+//
+//  INPreferences.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INSiriAuthorizationStatus.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
+@interface INPreferences : NSObject
+
++ (INSiriAuthorizationStatus)siriAuthorizationStatus NS_EXTENSION_UNAVAILABLE("siriAuthorizationStatus is not available to extensions. The main app is responsible for Siri authorization.");
++ (void)requestSiriAuthorization:(void (^)(INSiriAuthorizationStatus status))handler NS_EXTENSION_UNAVAILABLE("requestSiriAuthorization is not available to extensions. The main app is responsible for Siri authorization.");
++ (NSString *)siriLanguageCode;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPriceRange.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPriceRange.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPriceRange.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPriceRange.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,38 @@
+//
+//  INPriceRange.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
+@interface INPriceRange : NSObject <NSCopying, NSSecureCoding>
+
+- (instancetype)init NS_UNAVAILABLE;
+
+// "(min amount) to (max amount)"
+- (instancetype)initWithRangeBetweenPrice:(NSDecimalNumber *)firstPrice andPrice:(NSDecimalNumber *)secondPrice currencyCode:(NSString *)currencyCode NS_SWIFT_NAME(init(firstPrice:secondPrice:currencyCode:)) NS_DESIGNATED_INITIALIZER;
+
+// "Up to (amount)."
+- (instancetype)initWithMaximumPrice:(NSDecimalNumber *)maximumPrice currencyCode:(NSString *)currencyCode NS_SWIFT_NAME(init(maximumPrice:currencyCode:)) NS_DESIGNATED_INITIALIZER;
+
+// "Starting from (amount)."
+- (instancetype)initWithMinimumPrice:(NSDecimalNumber *)minimumPrice currencyCode:(NSString *)currencyCode NS_SWIFT_NAME(init(minimumPrice:currencyCode:)) NS_DESIGNATED_INITIALIZER;
+
+// "(amount)". Convenience initializer.
+- (instancetype)initWithPrice:(NSDecimalNumber *)price currencyCode:(NSString *)currencyCode NS_SWIFT_NAME(init(price:currencyCode:));
+
+// If a value is nil, the interval is open in that direction. Only one of these properties may be nil.
+@property (readonly, nullable, NS_NONATOMIC_IOSONLY) NSDecimalNumber *minimumPrice; // The lowest of the two prices used to construct this range.
+
+@property (readonly, nullable, NS_NONATOMIC_IOSONLY) NSDecimalNumber *maximumPrice; // The highest of the two prices used to construct this range.
+
+@property (readonly, NS_NONATOMIC_IOSONLY) NSString *currencyCode; // A ISO 4217 currency code. For a list of currency codes, see +[NSLocale ISOCurrencyCodes].
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRadioType.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRadioType.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRadioType.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRadioType.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,23 @@
+//
+//  INRadioType.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INRadioType_h
+#define INRadioType_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_ENUM(NSInteger, INRadioType) {
+    INRadioTypeUnknown = 0,
+    INRadioTypeAM,
+    INRadioTypeFM,
+    INRadioTypeHD,
+    INRadioTypeSatellite,
+    INRadioTypeDAB,
+} API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx);
+
+#endif // INRadioType_h
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRadioTypeResolutionResult.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRadioTypeResolutionResult.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRadioTypeResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRadioTypeResolutionResult.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,27 @@
+//
+//  INRadioTypeResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INRadioType.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(macosx)
+@interface INRadioTypeResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given INRadioType. The resolvedValue can be different than the original INRadioType. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedValue:(INRadioType)resolvedValue NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
++ (instancetype)confirmationRequiredWithValueToConfirm:(INRadioType)valueToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelativeReference.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelativeReference.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelativeReference.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelativeReference.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,20 @@
+//
+//  INRelativeReference.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INRelativeReference_h
+#define INRelativeReference_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_ENUM(NSInteger, INRelativeReference) {
+    INRelativeReferenceUnknown = 0,
+    INRelativeReferenceNext,
+    INRelativeReferencePrevious,
+} API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx);
+
+#endif // INRelativeReference_h
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelativeReferenceResolutionResult.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelativeReferenceResolutionResult.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelativeReferenceResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelativeReferenceResolutionResult.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,27 @@
+//
+//  INRelativeReferenceResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INRelativeReference.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(macosx)
+@interface INRelativeReferenceResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given INRelativeReference. The resolvedValue can be different than the original INRelativeReference. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedValue:(INRelativeReference)resolvedValue NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
++ (instancetype)confirmationRequiredWithValueToConfirm:(INRelativeReference)valueToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelativeSetting.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelativeSetting.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelativeSetting.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelativeSetting.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,22 @@
+//
+//  INRelativeSetting.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INRelativeSetting_h
+#define INRelativeSetting_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_ENUM(NSInteger, INRelativeSetting) {
+    INRelativeSettingUnknown = 0,
+    INRelativeSettingLowest,
+    INRelativeSettingLower,
+    INRelativeSettingHigher,
+    INRelativeSettingHighest,
+} API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx);
+
+#endif // INRelativeSetting_h
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelativeSettingResolutionResult.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelativeSettingResolutionResult.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelativeSettingResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelativeSettingResolutionResult.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,27 @@
+//
+//  INRelativeSettingResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INRelativeSetting.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(macosx)
+@interface INRelativeSettingResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given INRelativeSetting. The resolvedValue can be different than the original INRelativeSetting. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedValue:(INRelativeSetting)resolvedValue NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
++ (instancetype)confirmationRequiredWithValueToConfirm:(INRelativeSetting)valueToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestPaymentIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestPaymentIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestPaymentIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestPaymentIntent.h	2017-01-12 19:58:55.000000000 -0500
@@ -0,0 +1,104 @@
+//
+//  INRequestPaymentIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+@class INPerson;
+@class INPersonResolutionResult;
+@class INCurrencyAmount;
+@class INCurrencyAmountResolutionResult;
+@class INStringResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INRequestPaymentIntent : INIntent
+
+- (instancetype)initWithPayer:(nullable INPerson *)payer
+               currencyAmount:(nullable INCurrencyAmount *)currencyAmount
+                         note:(nullable NSString *)note NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INPerson *payer;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INCurrencyAmount *currencyAmount;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *note;
+
+@end
+
+@class INRequestPaymentIntentResponse;
+
+/*!
+ @brief Protocol to declare support for handling an INRequestPaymentIntent 
+ @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@protocol INRequestPaymentIntentHandling <NSObject>
+
+@required
+
+/*!
+ @brief handling method
+
+ @abstract Execute the task represented by the INRequestPaymentIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  requestPaymentIntent The input intent
+ @param  completion The response handling block takes a INRequestPaymentIntentResponse containing the details of the result of having executed the intent
+
+ @see  INRequestPaymentIntentResponse
+ */
+
+- (void)handleRequestPayment:(INRequestPaymentIntent *)intent
+                  completion:(void (^)(INRequestPaymentIntentResponse *response))completion NS_SWIFT_NAME(handle(requestPayment:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  requestPaymentIntent The input intent
+ @param  completion The response block contains an INRequestPaymentIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INRequestPaymentIntentResponse
+
+ */
+
+- (void)confirmRequestPayment:(INRequestPaymentIntent *)intent
+                   completion:(void (^)(INRequestPaymentIntentResponse *response))completion NS_SWIFT_NAME(confirm(requestPayment:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  requestPaymentIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolvePayerForRequestPayment:(INRequestPaymentIntent *)intent
+                       withCompletion:(void (^)(INPersonResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolvePayer(forRequestPayment:with:));
+
+- (void)resolveCurrencyAmountForRequestPayment:(INRequestPaymentIntent *)intent
+                                withCompletion:(void (^)(INCurrencyAmountResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveCurrencyAmount(forRequestPayment:with:));
+
+- (void)resolveNoteForRequestPayment:(INRequestPaymentIntent *)intent
+                      withCompletion:(void (^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveNote(forRequestPayment:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestPaymentIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestPaymentIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestPaymentIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestPaymentIntentResponse.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,44 @@
+//
+//  INRequestPaymentIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+@class INPaymentRecord;
+
+typedef NS_ENUM(NSInteger, INRequestPaymentIntentResponseCode) {
+    INRequestPaymentIntentResponseCodeUnspecified = 0,
+    INRequestPaymentIntentResponseCodeReady,
+    INRequestPaymentIntentResponseCodeInProgress,
+    INRequestPaymentIntentResponseCodeSuccess,
+    INRequestPaymentIntentResponseCodeFailure,
+    INRequestPaymentIntentResponseCodeFailureRequiringAppLaunch,
+    INRequestPaymentIntentResponseCodeFailureCredentialsUnverified,
+    INRequestPaymentIntentResponseCodeFailurePaymentsAmountBelowMinimum,
+    INRequestPaymentIntentResponseCodeFailurePaymentsAmountAboveMaximum,
+    INRequestPaymentIntentResponseCodeFailurePaymentsCurrencyUnsupported,
+    INRequestPaymentIntentResponseCodeFailureNoBankAccount,
+} API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INRequestPaymentIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INRequestPaymentIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INRequestPaymentIntentResponseCode code;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INPaymentRecord *paymentRecord;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestRideIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestRideIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestRideIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestRideIntent.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,125 @@
+//
+//  INRequestRideIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+@class CLPlacemark;
+@class INPlacemarkResolutionResult;
+@class INSpeakableString;
+@class INSpeakableStringResolutionResult;
+@class INIntegerResolutionResult;
+@class INPaymentMethod;
+@class INDateComponentsRange;
+@class INDateComponentsRangeResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INRequestRideIntent : INIntent
+
+- (instancetype)initWithPickupLocation:(nullable CLPlacemark *)pickupLocation
+                       dropOffLocation:(nullable CLPlacemark *)dropOffLocation
+                        rideOptionName:(nullable INSpeakableString *)rideOptionName
+                             partySize:(nullable NSNumber *)partySize
+                         paymentMethod:(nullable INPaymentMethod *)paymentMethod
+                   scheduledPickupTime:(nullable INDateComponentsRange *)scheduledPickupTime NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(10.3), watchos(3.2));
+
+// Specifies the location to to begin the ride.
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) CLPlacemark *pickupLocation;
+
+// Specifies where the ride should end.
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) CLPlacemark *dropOffLocation;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpeakableString *rideOptionName;
+
+// Defines the number of people in the party requesting the ride.
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *partySize NS_REFINED_FOR_SWIFT;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INPaymentMethod *paymentMethod;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INDateComponentsRange *scheduledPickupTime API_AVAILABLE(ios(10.3), watchos(3.2));
+
+@end
+
+@class INRequestRideIntentResponse;
+
+/*!
+ @brief Protocol to declare support for handling an INRequestRideIntent 
+ @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@protocol INRequestRideIntentHandling <NSObject>
+
+@required
+
+/*!
+ @brief handling method
+
+ @abstract Execute the task represented by the INRequestRideIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  requestRideIntent The input intent
+ @param  completion The response handling block takes a INRequestRideIntentResponse containing the details of the result of having executed the intent
+
+ @see  INRequestRideIntentResponse
+ */
+
+- (void)handleRequestRide:(INRequestRideIntent *)intent
+               completion:(void (^)(INRequestRideIntentResponse *response))completion NS_SWIFT_NAME(handle(requestRide:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  requestRideIntent The input intent
+ @param  completion The response block contains an INRequestRideIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INRequestRideIntentResponse
+
+ */
+
+- (void)confirmRequestRide:(INRequestRideIntent *)intent
+                completion:(void (^)(INRequestRideIntentResponse *response))completion NS_SWIFT_NAME(confirm(requestRide:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  requestRideIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolvePickupLocationForRequestRide:(INRequestRideIntent *)intent
+                             withCompletion:(void (^)(INPlacemarkResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolvePickupLocation(forRequestRide:with:));
+
+- (void)resolveDropOffLocationForRequestRide:(INRequestRideIntent *)intent
+                              withCompletion:(void (^)(INPlacemarkResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveDropOffLocation(forRequestRide:with:));
+
+- (void)resolveRideOptionNameForRequestRide:(INRequestRideIntent *)intent
+                             withCompletion:(void (^)(INSpeakableStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveRideOptionName(forRequestRide:with:));
+
+- (void)resolvePartySizeForRequestRide:(INRequestRideIntent *)intent
+                        withCompletion:(void (^)(INIntegerResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolvePartySize(forRequestRide:with:));
+
+- (void)resolveScheduledPickupTimeForRequestRide:(INRequestRideIntent *)intent
+                                  withCompletion:(void (^)(INDateComponentsRangeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveScheduledPickupTime(forRequestRide:with:))API_AVAILABLE(ios(10.3), watchos(3.2));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestRideIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestRideIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestRideIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestRideIntentResponse.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,43 @@
+//
+//  INRequestRideIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+@class INRideStatus;
+
+typedef NS_ENUM(NSInteger, INRequestRideIntentResponseCode) {
+    INRequestRideIntentResponseCodeUnspecified = 0,
+    INRequestRideIntentResponseCodeReady,
+    INRequestRideIntentResponseCodeInProgress,
+    INRequestRideIntentResponseCodeSuccess,
+    INRequestRideIntentResponseCodeFailure,
+    INRequestRideIntentResponseCodeFailureRequiringAppLaunch,
+    INRequestRideIntentResponseCodeFailureRequiringAppLaunchMustVerifyCredentials,
+    INRequestRideIntentResponseCodeFailureRequiringAppLaunchNoServiceInArea,
+    INRequestRideIntentResponseCodeFailureRequiringAppLaunchServiceTemporarilyUnavailable,
+    INRequestRideIntentResponseCodeFailureRequiringAppLaunchPreviousRideNeedsCompletion,
+} API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INRequestRideIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INRequestRideIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INRequestRideIntentResponseCode code;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INRideStatus *rideStatus;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestRideIntent_Deprecated.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestRideIntent_Deprecated.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestRideIntent_Deprecated.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestRideIntent_Deprecated.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,31 @@
+//
+//  INRequestRideIntent_Deprecated.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INRequestRideIntent.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface INRequestRideIntent (Deprecated)
+
+- (instancetype)initWithPickupLocation:(nullable CLPlacemark *)pickupLocation
+                       dropOffLocation:(nullable CLPlacemark *)dropOffLocation
+                        rideOptionName:(nullable INSpeakableString *)rideOptionName
+                             partySize:(nullable NSNumber *)partySize
+                         paymentMethod:(nullable INPaymentMethod *)paymentMethod NS_REFINED_FOR_SWIFT;
+
+- (instancetype)initWithPickupLocation:(nullable CLPlacemark *)pickupLocation
+                       dropOffLocation:(nullable CLPlacemark *)dropOffLocation
+                        rideOptionName:(nullable INSpeakableString *)rideOptionName
+                             partySize:(nullable NSNumber *)partySize
+                         paymentMethod:(nullable INPaymentMethod *)paymentMethod
+                            pickupTime:(nullable INDateComponentsRange *)scheduledPickupTime NS_REFINED_FOR_SWIFT;
+
+@property (readonly, nullable, NS_NONATOMIC_IOSONLY) INDateComponentsRange *pickupTime;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurant.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurant.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurant.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurant.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,28 @@
+//
+//  INRestaurant.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+// This API requires you to work with Apple Maps before your application can use it. For information on how to get started, please go to MapsConnect.
+//
+// http://mapsconnect.apple.com/info/extensions
+
+#import <Intents/INIntent.h>
+#import <CoreLocation/CoreLocation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(macosx)
+@interface INRestaurant : NSObject <NSSecureCoding, NSCopying>
+
+- (instancetype)initWithLocation:(CLLocation *)location name:(NSString *)name vendorIdentifier:(NSString *)vendorIdentifier restaurantIdentifier:(NSString *)restaurantIdentifier NS_DESIGNATED_INITIALIZER;
+
+@property (copy, NS_NONATOMIC_IOSONLY) CLLocation *location;
+@property (copy, NS_NONATOMIC_IOSONLY) NSString *name;
+@property (copy, NS_NONATOMIC_IOSONLY) NSString *vendorIdentifier; // provider's vendor identifier
+@property (copy, NS_NONATOMIC_IOSONLY) NSString *restaurantIdentifier; // vendor specific restaurant identifier. should match what Maps is ingesting through its data pipeline for the vendor.
+
+@end
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuest.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuest.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuest.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuest.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,25 @@
+//
+//  INRestaurantGuest.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+// This API requires you to work with Apple Maps before your application can use it. For information on how to get started, please go to MapsConnect.
+//
+// http://mapsconnect.apple.com/info/extensions
+
+#import <Intents/INPerson.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(macosx)
+@interface INRestaurantGuest : INPerson
+
+- (instancetype)initWithNameComponents:(nullable NSPersonNameComponents *)nameComponents phoneNumber:(nullable NSString *)phoneNumber emailAddress:(nullable NSString *)emailAddress NS_DESIGNATED_INITIALIZER;
+
+@property (copy, nullable, NS_NONATOMIC_IOSONLY) NSString *phoneNumber;
+@property (copy, nullable, NS_NONATOMIC_IOSONLY) NSString *emailAddress;
+
+@end
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuestDisplayPreferences.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuestDisplayPreferences.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuestDisplayPreferences.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuestDisplayPreferences.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,26 @@
+//
+//  INRestaurantGuestDisplayPreferences.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+// This API requires you to work with Apple Maps before your application can use it. For information on how to get started, please go to MapsConnect.
+//
+// http://mapsconnect.apple.com/info/extensions
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(macosx)
+@interface INRestaurantGuestDisplayPreferences : NSObject <NSSecureCoding, NSCopying>
+
+@property (NS_NONATOMIC_IOSONLY) BOOL nameFieldFirstNameOptional; // indicates whether first name field is marked optional, defaults to NO
+@property (NS_NONATOMIC_IOSONLY) BOOL nameFieldLastNameOptional; // indicates whether last name field is marked optional, defaults to NO
+
+@property (NS_NONATOMIC_IOSONLY) BOOL nameFieldShouldBeDisplayed; // indicates whether name input field should be displayed, defaults to YES
+@property (NS_NONATOMIC_IOSONLY) BOOL emailAddressFieldShouldBeDisplayed; // indicates whether email address input field should be displayed, defaults to YES
+@property (NS_NONATOMIC_IOSONLY) BOOL phoneNumberFieldShouldBeDisplayed; // indicates whether phone number field should be displayed, defaults to YES
+
+@property (NS_NONATOMIC_IOSONLY) BOOL nameEditable; // indicates whether the name field should be user editable, defaults to YES
+@property (NS_NONATOMIC_IOSONLY) BOOL emailAddressEditable; // indicates whether the email address field should be user editable, defaults to YES
+@property (NS_NONATOMIC_IOSONLY) BOOL phoneNumberEditable; // indicates whether the phone number field should be user editable, defaults to YES
+
+@end
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuestResolutionResult.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuestResolutionResult.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuestResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuestResolutionResult.h	2017-01-12 20:09:32.000000000 -0500
@@ -0,0 +1,28 @@
+//
+//  INRestaurantGuestResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+//  This API requires you to work with Apple Maps before your application can use it. For information on how to get started, please go to MapsConnect.
+//
+//  http://mapsconnect.apple.com/info/extensions
+
+#import <Intents/INIntentResolutionResult.h>
+
+@class INRestaurantGuest;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+@interface INRestaurantGuestResolutionResult : INIntentResolutionResult
+
++ (instancetype)successWithResolvedRestaurantGuest:(INRestaurantGuest *)resolvedRestaurantGuest NS_SWIFT_NAME(success(with:));
+
++ (instancetype)disambiguationWithRestaurantGuestsToDisambiguate:(NSArray<INRestaurantGuest *> *)restaurantGuestsToDisambiguate NS_SWIFT_NAME(disambiguation(with:));
+
++ (instancetype)confirmationRequiredWithRestaurantGuestToConfirm:(nullable INRestaurantGuest *)restaurantGuestToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantOffer.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantOffer.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantOffer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantOffer.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,24 @@
+//
+//  INRestaurantOffer.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+// This API requires you to work with Apple Maps before your application can use it. For information on how to get started, please go to MapsConnect.
+//
+// http://mapsconnect.apple.com/info/extensions
+
+#import <Intents/INIntent.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(macosx)
+@interface INRestaurantOffer : NSObject <NSSecureCoding, NSCopying>
+
+@property (copy, NS_NONATOMIC_IOSONLY) NSString *offerTitleText;
+@property (copy, NS_NONATOMIC_IOSONLY) NSString *offerDetailText;
+@property (copy, NS_NONATOMIC_IOSONLY) NSString *offerIdentifier;
+
+@end
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantReservationBooking.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantReservationBooking.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantReservationBooking.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantReservationBooking.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,37 @@
+//
+//  INRestaurantReservationBooking.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+// This API requires you to work with Apple Maps before your application can use it. For information on how to get started, please go to MapsConnect.
+//
+// http://mapsconnect.apple.com/info/extensions
+
+#import <Foundation/Foundation.h>
+#import <Intents/INRestaurant.h>
+#import <Intents/INRestaurantOffer.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(macosx)
+// represents a booking at a restaurant during a given time for a given party size
+@interface INRestaurantReservationBooking : NSObject <NSSecureCoding, NSCopying>
+
+- (instancetype)initWithRestaurant:(INRestaurant *)restaurant bookingDate:(NSDate *)bookingDate partySize:(NSUInteger)partySize bookingIdentifier:(NSString *)bookingIdentifier NS_DESIGNATED_INITIALIZER;
+
+@property (copy, NS_NONATOMIC_IOSONLY) INRestaurant *restaurant;
+@property (copy, nullable, NS_NONATOMIC_IOSONLY) NSString *bookingDescription; // A nullable string describing the booking
+@property (copy, NS_NONATOMIC_IOSONLY) NSDate *bookingDate;
+@property (NS_NONATOMIC_IOSONLY) NSUInteger partySize;
+@property (copy, NS_NONATOMIC_IOSONLY) NSString *bookingIdentifier; // A vendor specific identifier that refers to this booking.
+@property (getter = isBookingAvailable, NS_NONATOMIC_IOSONLY) BOOL bookingAvailable; // Boolean indicating whether timeslot is available for booking. Defaults to YES.
+@property (copy, nullable, NS_NONATOMIC_IOSONLY) NSArray <INRestaurantOffer *> *offers;
+@property (NS_NONATOMIC_IOSONLY) BOOL requiresManualRequest; // YES means restaurant must be contacted by phone before confirmation is given. Defaults to NO.
+@property (NS_NONATOMIC_IOSONLY) BOOL requiresEmailAddress; // YES means an email address is required to book. Defaults to NO.
+@property (NS_NONATOMIC_IOSONLY) BOOL requiresName; // YES means a name is required to book. Defaults to NO.
+@property (NS_NONATOMIC_IOSONLY) BOOL requiresPhoneNumber; // YES means a phone number required to book. Defaults to NO.
+
+@end
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantReservationUserBooking.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantReservationUserBooking.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantReservationUserBooking.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantReservationUserBooking.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,37 @@
+//
+//  INRestaurantReservationUserBooking.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+// This API requires you to work with Apple Maps before your application can use it. For information on how to get started, please go to MapsConnect.
+//
+// http://mapsconnect.apple.com/info/extensions
+
+#import <Intents/INIntent.h>
+#import <Intents/INRestaurantReservationBooking.h>
+#import <Intents/INRestaurantGuest.h>
+#import <Intents/INRestaurantOffer.h>
+
+typedef NS_ENUM (NSUInteger, INRestaurantReservationUserBookingStatus) {
+    INRestaurantReservationUserBookingStatusPending,
+    INRestaurantReservationUserBookingStatusConfirmed,
+    INRestaurantReservationUserBookingStatusDenied
+};
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(macosx)
+NS_ASSUME_NONNULL_BEGIN
+@interface INRestaurantReservationUserBooking : INRestaurantReservationBooking <NSCopying>
+
+- (instancetype)initWithRestaurant:(INRestaurant *)restaurant bookingDate:(NSDate *)bookingDate partySize:(NSUInteger)partySize bookingIdentifier:(NSString *)bookingIdentifier guest:(INRestaurantGuest *)guest status:(INRestaurantReservationUserBookingStatus)status dateStatusModified:(NSDate *)dateStatusModified;
+
+@property (copy, NS_NONATOMIC_IOSONLY) INRestaurantGuest *guest;
+@property (copy, nullable, NS_NONATOMIC_IOSONLY) NSString *advisementText; // a string representing restaurant specific information related to the reservation: things like late policies, parking instructions, or specials
+@property (copy, nullable, NS_NONATOMIC_IOSONLY) INRestaurantOffer *selectedOffer; // an offer, if any, attached to the booking
+@property (copy, nullable, NS_NONATOMIC_IOSONLY) NSString *guestProvidedSpecialRequestText; // any user-specified special request text submitted with the reservation
+@property (NS_NONATOMIC_IOSONLY) INRestaurantReservationUserBookingStatus status; // an enum indicating whether a booking was denied, pending, or confirmed
+@property (NS_NONATOMIC_IOSONLY) NSDate *dateStatusModified; // date indicating when the status was updated to its current value
+
+@end
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantResolutionResult.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantResolutionResult.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantResolutionResult.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,28 @@
+//
+//  INRestaurantResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+//  This API requires you to work with Apple Maps before your application can use it. For information on how to get started, please go to MapsConnect.
+//
+//  http://mapsconnect.apple.com/info/extensions
+
+#import <Intents/INIntentResolutionResult.h>
+
+@class INRestaurant;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+@interface INRestaurantResolutionResult : INIntentResolutionResult
+
++ (instancetype)successWithResolvedRestaurant:(INRestaurant *)resolvedRestaurant NS_SWIFT_NAME(success(with:));
+
++ (instancetype)disambiguationWithRestaurantsToDisambiguate:(NSArray<INRestaurant *> *)restaurantsToDisambiguate NS_SWIFT_NAME(disambiguation(with:));
+
++ (instancetype)confirmationRequiredWithRestaurantToConfirm:(nullable INRestaurant *)restaurantToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INResumeWorkoutIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INResumeWorkoutIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INResumeWorkoutIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INResumeWorkoutIntent.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,90 @@
+//
+//  INResumeWorkoutIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+@class INSpeakableString;
+@class INSpeakableStringResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INResumeWorkoutIntent : INIntent
+
+// Designated initializer. The `workoutName` can use `INWorkoutNameIdentifier` as its `identifier` parameter.
+- (instancetype)initWithWorkoutName:(nullable INSpeakableString *)workoutName NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpeakableString *workoutName;
+
+@end
+
+@class INResumeWorkoutIntentResponse;
+
+/*!
+ @brief Protocol to declare support for handling an INResumeWorkoutIntent 
+ @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@protocol INResumeWorkoutIntentHandling <NSObject>
+
+@required
+
+/*!
+ @brief handling method
+
+ @abstract Execute the task represented by the INResumeWorkoutIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  resumeWorkoutIntent The input intent
+ @param  completion The response handling block takes a INResumeWorkoutIntentResponse containing the details of the result of having executed the intent
+
+ @see  INResumeWorkoutIntentResponse
+ */
+
+- (void)handleResumeWorkout:(INResumeWorkoutIntent *)intent
+                 completion:(void (^)(INResumeWorkoutIntentResponse *response))completion NS_SWIFT_NAME(handle(resumeWorkout:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  resumeWorkoutIntent The input intent
+ @param  completion The response block contains an INResumeWorkoutIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INResumeWorkoutIntentResponse
+
+ */
+
+- (void)confirmResumeWorkout:(INResumeWorkoutIntent *)intent
+                  completion:(void (^)(INResumeWorkoutIntentResponse *response))completion NS_SWIFT_NAME(confirm(resumeWorkout:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  resumeWorkoutIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveWorkoutNameForResumeWorkout:(INResumeWorkoutIntent *)intent
+                            withCompletion:(void (^)(INSpeakableStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveWorkoutName(forResumeWorkout:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INResumeWorkoutIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INResumeWorkoutIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INResumeWorkoutIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INResumeWorkoutIntentResponse.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,35 @@
+//
+//  INResumeWorkoutIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+typedef NS_ENUM(NSInteger, INResumeWorkoutIntentResponseCode) {
+    INResumeWorkoutIntentResponseCodeUnspecified = 0,
+    INResumeWorkoutIntentResponseCodeReady,
+    INResumeWorkoutIntentResponseCodeContinueInApp,
+    INResumeWorkoutIntentResponseCodeFailure,
+    INResumeWorkoutIntentResponseCodeFailureRequiringAppLaunch,
+    INResumeWorkoutIntentResponseCodeFailureNoMatchingWorkout,
+} API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INResumeWorkoutIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INResumeWorkoutIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INResumeWorkoutIntentResponseCode code;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideCompletionStatus.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideCompletionStatus.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideCompletionStatus.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideCompletionStatus.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,58 @@
+//
+//  INRideCompletionStatus.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+@class INCurrencyAmount;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+@interface INRideCompletionStatus: NSObject <NSCopying, NSSecureCoding>
+
+- (instancetype)init NS_UNAVAILABLE;
+
+// The ride completed.
++ (instancetype)completed;
+
+// The ride completed. The fare in the provided amount was successfully paid; this amount may be displayed to the user.
++ (instancetype)completedWithSettledPaymentAmount:(INCurrencyAmount *)settledPaymentAmount NS_SWIFT_NAME(completed(settled:));
+
+// The ride completed but there is a payment outstanding that the user needs to settle in the application.
+// The .completionUserActivity should be set, and will be continued in your application to perform payment tasks.
++ (instancetype)completedWithOutstandingPaymentAmount:(INCurrencyAmount *)outstandingPaymentAmount NS_SWIFT_NAME(completed(outstanding:));
+
+// The ride was canceled by the service (e.g. because the driver asked to cancel)
++ (instancetype)canceledByService;
+
+// The ride was canceled by the user (e.g. by doing so through your application)
++ (instancetype)canceledByUser;
+
+// The ride was canceled by the service because the passenger was not present for pickup and the vehicle maximum wait time elapsed.
++ (instancetype)canceledMissedPickup;
+
+// If this property is set, UI may be shown to the user to complete post-ride tasks (e.g. for feedback or settling outstanding payment). Acting on that UI will continue this activity in your application.
+@property (readwrite, strong, nullable, NS_NONATOMIC_IOSONLY) NSUserActivity *completionUserActivity;
+
+// YES if the ride was completed.
+@property (readonly, NS_NONATOMIC_IOSONLY, getter=isCompleted) BOOL completed;
+
+// YES if the ride was canceled.
+@property (readonly, NS_NONATOMIC_IOSONLY, getter=isCanceled) BOOL canceled;
+
+// YES if the user missed the pickup. This is only YES if .canceled is YES.
+@property (readonly, NS_NONATOMIC_IOSONLY, getter=isMissedPickup) BOOL missedPickup;
+
+// The payment amount, if any.
+@property (readonly, strong, nullable, NS_NONATOMIC_IOSONLY) INCurrencyAmount *paymentAmount;
+
+// Whether the payment is outstanding (YES) or settled (NO).
+@property (readonly, NS_NONATOMIC_IOSONLY, getter=isOutstanding) BOOL outstanding;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideDriver.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideDriver.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideDriver.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideDriver.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,29 @@
+//
+//  INRideDriver.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INPerson.h>
+
+@class INImage;
+@class INPersonHandle;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
+@interface INRideDriver : INPerson <NSCopying, NSSecureCoding>
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *rating;
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *phoneNumber;
+
+- (instancetype)initWithPhoneNumber:(NSString *)phoneNumber
+                     nameComponents:(nullable NSPersonNameComponents *)nameComponents
+                        displayName:(nullable NSString *)displayName
+                              image:(nullable INImage *)image
+                             rating:(nullable NSString *)rating NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(10.2), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+@end
+ 
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideDriver_Deprecated.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideDriver_Deprecated.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideDriver_Deprecated.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideDriver_Deprecated.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,35 @@
+//
+//  INRideDriver_Deprecated.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INRideDriver.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface INRideDriver (Deprecated)
+
+- (instancetype)initWithPersonHandle:(INPersonHandle *)personHandle
+                      nameComponents:(nullable NSPersonNameComponents *)nameComponents
+                         displayName:(nullable NSString *)displayName
+                               image:(nullable INImage *)image
+                              rating:(nullable NSString *)rating
+                         phoneNumber:(nullable NSString *)phoneNumber API_DEPRECATED("Use the designated initializer instead", ios(10.0, 10.2));
+
+- (instancetype)initWithHandle:(NSString *)handle
+                   displayName:(nullable NSString *)displayName
+                         image:(nullable INImage *)image
+                        rating:(nullable NSString *)rating
+                   phoneNumber:(nullable NSString *)phoneNumber API_DEPRECATED("Use the designated initializer instead", ios(10.0, 10.0));
+
+- (instancetype)initWithHandle:(NSString *)handle
+                nameComponents:(NSPersonNameComponents *)nameComponents
+                         image:(nullable INImage *)image
+                        rating:(nullable NSString *)rating
+                   phoneNumber:(nullable NSString *)phoneNumber API_DEPRECATED("Use the designated initializer instead", ios(10.0, 10.0));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideFareLineItem.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideFareLineItem.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideFareLineItem.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideFareLineItem.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,21 @@
+//
+//  INRideFareLineItem.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_CLASS_AVAILABLE(NA, 10_0) __TVOS_PROHIBITED __WATCHOS_AVAILABLE(3_0)
+@interface INRideFareLineItem : NSObject <NSCopying, NSSecureCoding>
+
+// A single line item in a set of pricing line items that describes
+- (instancetype)initWithTitle:(NSString *)title price:(NSDecimalNumber *)price currencyCode:(NSString *)currencyCode NS_DESIGNATED_INITIALIZER;
+- (instancetype)init NS_UNAVAILABLE;
+
+@property (readonly, nonatomic) NSString *title; // e.g. "Base fare", or "+ per mile"
+@property (readonly, nonatomic) NSDecimalNumber *price; // e.g. '4.50'
+@property (readonly, nonatomic) NSString *currencyCode; // the ISO currency code for the currency for this price, e.g. "USD" for U.S. Dollar.
+
+@end
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideOption.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideOption.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideOption.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideOption.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,55 @@
+//
+//  INRideOption.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+@class INPriceRange;
+@class INRidePartySizeOption;
+@class INRideFareLineItem;
+@class INImage;
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE(NA, 10_0) __TVOS_PROHIBITED __WATCHOS_AVAILABLE(3_0)
+@interface INRideOption : NSObject <NSCopying, NSSecureCoding>
+
+- (instancetype)init NS_UNAVAILABLE;
+
+- (instancetype)initWithName:(NSString *)name
+         estimatedPickupDate:(NSDate *)estimatedPickupDate NS_DESIGNATED_INITIALIZER;
+
+- (nullable instancetype)initWithCoder:(NSCoder *)decoder NS_DESIGNATED_INITIALIZER;
+
+@property (readwrite, copy, NS_NONATOMIC_IOSONLY) NSString *name; // a name for the ride option.
+
+@property (readwrite, copy, NS_NONATOMIC_IOSONLY) NSDate *estimatedPickupDate; // used for providing an ETA to the user.
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INPriceRange *priceRange; // The indicative range of prices for this option.
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *usesMeteredFare; // If @YES, the fare will be metered by the driver, and price range information will be noted as unavailable.
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *disclaimerMessage; // A message that includes warnings or disclaimers shown to the user before they confirm the request. For example: "This ride may make multiple stops", or "This ride may be shared with other passengers".
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INRidePartySizeOption *> *availablePartySizeOptions; // Possible party size options for this ride. An empty array indicates selecting a party size is not required.
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *availablePartySizeOptionsSelectionPrompt; // A message that is shown besides the available party sizes for the user.
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *specialPricing; // eg "47.5x Surge" or "Sale"
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INImage *specialPricingBadgeImage; // a vendor-specific badge image that represents special pricing.
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INRideFareLineItem *> *fareLineItems; // A set of line items for fare pricing.
+@property (readwrite, strong, nullable, NS_NONATOMIC_IOSONLY) NSUserActivity *userActivityForBookingInApplication; // If set, the user will be asked to open the ride booking application to book for this ride option. (When the user selects this option, the system will open your application and continue this NSUserActivity in it.) Leave this set to nil to allow an Apple client (e.g. Siri, Maps) to instead book the ride on your app's behalf, which is preferred where possible.
+
+@end
+
+#pragma mark - Deprecated
+
+@interface INRideOption (Deprecated)
+
+@property (nonatomic, copy, nullable) NSString *identifier; // a unique identifier for this ride.
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRidePartySizeOption.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRidePartySizeOption.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRidePartySizeOption.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRidePartySizeOption.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,28 @@
+//
+//  INRidePartySizeOption.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+@class INPriceRange;
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE(NA, 10_0) __TVOS_PROHIBITED __WATCHOS_AVAILABLE(3_0)
+@interface INRidePartySizeOption : NSObject <NSCopying, NSSecureCoding>
+
+// A single party size in a set of party size selections. Each size may have a different price range.
+- (instancetype)initWithPartySizeRange:(NSRange)partySizeRange sizeDescription:(NSString *)sizeDescription priceRange:(nullable INPriceRange *)priceRange NS_DESIGNATED_INITIALIZER;
+- (instancetype)init NS_UNAVAILABLE;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) NSRange partySizeRange; // The number of people allowed, e.g. NSMakeRange(1, 0) for one person, or NSMakeRange(1, 2) for 1 to 3 people.
+@property (readonly, NS_NONATOMIC_IOSONLY) NSString *sizeDescription; // e.g. "1 passenger" or "1-3 passengers".
+@property (readonly, nullable, NS_NONATOMIC_IOSONLY) INPriceRange *priceRange; // the price range for this party size, which may be different from the indicative price range for the ride. If nil, the price range for the associated ride is valid instead.
+
+@end
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRidePhase.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRidePhase.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRidePhase.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRidePhase.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,24 @@
+//
+//  INRidePhase.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INRidePhase_h
+#define INRidePhase_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_ENUM(NSInteger, INRidePhase) {
+    INRidePhaseUnknown = 0,
+    INRidePhaseReceived,
+    INRidePhaseConfirmed,
+    INRidePhaseOngoing,
+    INRidePhaseCompleted,
+    INRidePhaseApproachingPickup,
+    INRidePhasePickup,
+} API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+#endif // INRidePhase_h
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideStatus.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideStatus.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideStatus.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideStatus.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,58 @@
+//
+//  INRideStatus.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <Intents/INRidePhase.h>
+
+@class CLPlacemark;
+@class INDateComponentsRange;
+@class INRideVehicle;
+@class INRideDriver;
+@class INRideOption;
+@class INRideCompletionStatus;
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE(NA, 10_0) __TVOS_PROHIBITED __WATCHOS_AVAILABLE(3_0)
+@interface INRideStatus : NSObject <NSCopying, NSSecureCoding>
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *rideIdentifier;
+
+@property (readwrite, assign, NS_NONATOMIC_IOSONLY) INRidePhase phase;
+
+// This property should be set if the phase is INRidePhaseCompleted.
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INRideCompletionStatus *completionStatus;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INRideVehicle *vehicle;
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INRideDriver *driver;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSDate *estimatedPickupDate;
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSDate *estimatedDropOffDate;
+
+// This is the date after arrival at the pickup location after which the ride may stop waiting for the passenger to be picked up.
+// The passenger is expected to arrive at pickup before this date.
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSDate *estimatedPickupEndDate;
+
+// Time range for the scheduled pickup.
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INDateComponentsRange *scheduledPickupTime API_AVAILABLE(ios(10.3), watchos(3.2));
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) CLPlacemark *pickupLocation;
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<CLPlacemark *> *waypoints;
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) CLPlacemark *dropOffLocation;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INRideOption *rideOption;
+
+@property (readwrite, strong, nullable, NS_NONATOMIC_IOSONLY) NSUserActivity *userActivityForCancelingInApplication; // If set, and the ride hasn't completed or been canceled yet, the system may open the containing application and request continuation of this activity to request that the ride be canceled. It is appropriate to show confirmation UI to the user when this happens.
+
+// These actions may be available for the user to choose during the ride.
+// When shown, the .title of each activity will presented to the user. Selecting an activity will open your application to continue it.
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<NSUserActivity *> *additionalActionActivities;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideVehicle.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideVehicle.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideVehicle.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideVehicle.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,23 @@
+//
+//  INRideVehicle.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+@class CLLocation;
+@class INImage;
+
+NS_CLASS_AVAILABLE(NA, 10_0) __TVOS_PROHIBITED __WATCHOS_AVAILABLE(3_0)
+@interface INRideVehicle : NSObject <NSCopying, NSSecureCoding>
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) CLLocation *location; // The course of this location is significant; see below.
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *registrationPlate;
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *manufacturer;
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *model;
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INImage *mapAnnotationImage; // An image suitable for display as a map annotation. Will be centered at the coordinate provided through the .vehicleLocation property, and rotated to match that location's course.
+
+@end
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSaveProfileInCarIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSaveProfileInCarIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSaveProfileInCarIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSaveProfileInCarIntent.h	2017-01-13 03:41:34.000000000 -0500
@@ -0,0 +1,95 @@
+//
+//  INSaveProfileInCarIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+@class INIntegerResolutionResult;
+@class INStringResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(watchos, macosx)
+@interface INSaveProfileInCarIntent : INIntent
+
+- (instancetype)initWithProfileNumber:(nullable NSNumber *)profileNumber
+                          profileName:(nullable NSString *)profileName NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(10.2));
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *profileNumber NS_REFINED_FOR_SWIFT;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *profileName API_AVAILABLE(ios(10.2));
+
+@end
+
+@class INSaveProfileInCarIntentResponse;
+
+/*!
+ @brief Protocol to declare support for handling an INSaveProfileInCarIntent 
+ @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(watchos, macosx)
+@protocol INSaveProfileInCarIntentHandling <NSObject>
+
+@required
+
+/*!
+ @brief handling method
+
+ @abstract Execute the task represented by the INSaveProfileInCarIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  saveProfileInCarIntent The input intent
+ @param  completion The response handling block takes a INSaveProfileInCarIntentResponse containing the details of the result of having executed the intent
+
+ @see  INSaveProfileInCarIntentResponse
+ */
+
+- (void)handleSaveProfileInCar:(INSaveProfileInCarIntent *)intent
+                    completion:(void (^)(INSaveProfileInCarIntentResponse *response))completion NS_SWIFT_NAME(handle(saveProfileInCar:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  saveProfileInCarIntent The input intent
+ @param  completion The response block contains an INSaveProfileInCarIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INSaveProfileInCarIntentResponse
+
+ */
+
+- (void)confirmSaveProfileInCar:(INSaveProfileInCarIntent *)intent
+                     completion:(void (^)(INSaveProfileInCarIntentResponse *response))completion NS_SWIFT_NAME(confirm(saveProfileInCar:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  saveProfileInCarIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveProfileNumberForSaveProfileInCar:(INSaveProfileInCarIntent *)intent
+                                 withCompletion:(void (^)(INIntegerResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveProfileNumber(forSaveProfileInCar:with:));
+
+- (void)resolveProfileNameForSaveProfileInCar:(INSaveProfileInCarIntent *)intent
+                               withCompletion:(void (^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveProfileName(forSaveProfileInCar:with:))API_AVAILABLE(ios(10.2));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSaveProfileInCarIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSaveProfileInCarIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSaveProfileInCarIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSaveProfileInCarIntentResponse.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,35 @@
+//
+//  INSaveProfileInCarIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+typedef NS_ENUM(NSInteger, INSaveProfileInCarIntentResponseCode) {
+    INSaveProfileInCarIntentResponseCodeUnspecified = 0,
+    INSaveProfileInCarIntentResponseCodeReady,
+    INSaveProfileInCarIntentResponseCodeInProgress,
+    INSaveProfileInCarIntentResponseCodeSuccess,
+    INSaveProfileInCarIntentResponseCodeFailure,
+    INSaveProfileInCarIntentResponseCodeFailureRequiringAppLaunch,
+} API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(watchos, macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(watchos, macosx)
+@interface INSaveProfileInCarIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INSaveProfileInCarIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INSaveProfileInCarIntentResponseCode code;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSaveProfileInCarIntent_Deprecated.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSaveProfileInCarIntent_Deprecated.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSaveProfileInCarIntent_Deprecated.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSaveProfileInCarIntent_Deprecated.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,25 @@
+//
+//  INSaveProfileInCarIntent_Deprecated.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#if (defined(TARGET_OS_WATCH) && !TARGET_OS_WATCH)
+
+#import <Intents/INSaveProfileInCarIntent.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface INSaveProfileInCarIntent (Deprecated)
+
+- (instancetype)initWithProfileNumber:(nullable NSNumber *)profileNumber
+                         profileLabel:(nullable NSString *)profileLabel API_DEPRECATED("Use `-initWithProfileNumber:profileName:` method instead.", ios(10.0, 10.2)) API_UNAVAILABLE(watchos) NS_REFINED_FOR_SWIFT;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *profileLabel API_DEPRECATED("Use `profileName` property instead.", ios(10.0, 10.2)) API_UNAVAILABLE(watchos);
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchCallHistoryIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchCallHistoryIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchCallHistoryIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchCallHistoryIntent.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,110 @@
+//
+//  INSearchCallHistoryIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INCallCapabilityOptions.h>
+#import <Intents/INCallRecordType.h>
+
+@class INCallRecordTypeResolutionResult;
+@class INDateComponentsRange;
+@class INDateComponentsRangeResolutionResult;
+@class INPerson;
+@class INPersonResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+@interface INSearchCallHistoryIntent : INIntent
+
+- (instancetype)initWithCallType:(INCallRecordType)callType
+                     dateCreated:(nullable INDateComponentsRange *)dateCreated
+                       recipient:(nullable INPerson *)recipient
+                callCapabilities:(INCallCapabilityOptions)callCapabilities NS_DESIGNATED_INITIALIZER;
+
+// What type of call record to search for.
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INCallRecordType callType;
+
+// Date of the call to search for in the call history.
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INDateComponentsRange *dateCreated;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INPerson *recipient;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INCallCapabilityOptions callCapabilities;
+
+@end
+
+@class INSearchCallHistoryIntentResponse;
+
+/*!
+ @brief Protocol to declare support for handling an INSearchCallHistoryIntent 
+ @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+@protocol INSearchCallHistoryIntentHandling <NSObject>
+
+@required
+
+/*!
+ @brief handling method
+
+ @abstract Execute the task represented by the INSearchCallHistoryIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  searchCallHistoryIntent The input intent
+ @param  completion The response handling block takes a INSearchCallHistoryIntentResponse containing the details of the result of having executed the intent
+
+ @see  INSearchCallHistoryIntentResponse
+ */
+
+- (void)handleSearchCallHistory:(INSearchCallHistoryIntent *)intent
+                     completion:(void (^)(INSearchCallHistoryIntentResponse *response))completion NS_SWIFT_NAME(handle(searchCallHistory:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  searchCallHistoryIntent The input intent
+ @param  completion The response block contains an INSearchCallHistoryIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INSearchCallHistoryIntentResponse
+
+ */
+
+- (void)confirmSearchCallHistory:(INSearchCallHistoryIntent *)intent
+                      completion:(void (^)(INSearchCallHistoryIntentResponse *response))completion NS_SWIFT_NAME(confirm(searchCallHistory:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  searchCallHistoryIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveCallTypeForSearchCallHistory:(INSearchCallHistoryIntent *)intent
+                             withCompletion:(void (^)(INCallRecordTypeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveCallType(forSearchCallHistory:with:));
+
+- (void)resolveDateCreatedForSearchCallHistory:(INSearchCallHistoryIntent *)intent
+                                withCompletion:(void (^)(INDateComponentsRangeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveDateCreated(forSearchCallHistory:with:));
+
+- (void)resolveRecipientForSearchCallHistory:(INSearchCallHistoryIntent *)intent
+                              withCompletion:(void (^)(INPersonResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveRecipient(forSearchCallHistory:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchCallHistoryIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchCallHistoryIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchCallHistoryIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchCallHistoryIntentResponse.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,34 @@
+//
+//  INSearchCallHistoryIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+typedef NS_ENUM(NSInteger, INSearchCallHistoryIntentResponseCode) {
+    INSearchCallHistoryIntentResponseCodeUnspecified = 0,
+    INSearchCallHistoryIntentResponseCodeReady,
+    INSearchCallHistoryIntentResponseCodeContinueInApp,
+    INSearchCallHistoryIntentResponseCodeFailure,
+    INSearchCallHistoryIntentResponseCodeFailureRequiringAppLaunch,
+    INSearchCallHistoryIntentResponseCodeFailureAppConfigurationRequired,
+} API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2));
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+@interface INSearchCallHistoryIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INSearchCallHistoryIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INSearchCallHistoryIntentResponseCode code;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForBillsIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForBillsIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForBillsIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForBillsIntent.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,120 @@
+//
+//  INSearchForBillsIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INBillType.h>
+#import <Intents/INPaymentStatus.h>
+
+@class INBillPayee;
+@class INBillPayeeResolutionResult;
+@class INDateComponentsRange;
+@class INDateComponentsRangeResolutionResult;
+@class INBillTypeResolutionResult;
+@class INPaymentStatusResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.3), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INSearchForBillsIntent : INIntent
+
+- (instancetype)initWithBillPayee:(nullable INBillPayee *)billPayee
+                 paymentDateRange:(nullable INDateComponentsRange *)paymentDateRange
+                         billType:(INBillType)billType
+                           status:(INPaymentStatus)status
+                     dueDateRange:(nullable INDateComponentsRange *)dueDateRange NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INBillPayee *billPayee;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INDateComponentsRange *paymentDateRange;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INBillType billType;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INPaymentStatus status;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INDateComponentsRange *dueDateRange;
+
+@end
+
+@class INSearchForBillsIntentResponse;
+
+/*!
+ @brief Protocol to declare support for handling an INSearchForBillsIntent 
+ @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(10.3), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@protocol INSearchForBillsIntentHandling <NSObject>
+
+@required
+
+/*!
+ @brief handling method
+
+ @abstract Execute the task represented by the INSearchForBillsIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  searchForBillsIntent The input intent
+ @param  completion The response handling block takes a INSearchForBillsIntentResponse containing the details of the result of having executed the intent
+
+ @see  INSearchForBillsIntentResponse
+ */
+
+- (void)handleSearchForBills:(INSearchForBillsIntent *)intent
+                  completion:(void (^)(INSearchForBillsIntentResponse *response))completion NS_SWIFT_NAME(handle(searchForBills:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  searchForBillsIntent The input intent
+ @param  completion The response block contains an INSearchForBillsIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INSearchForBillsIntentResponse
+
+ */
+
+- (void)confirmSearchForBills:(INSearchForBillsIntent *)intent
+                   completion:(void (^)(INSearchForBillsIntentResponse *response))completion NS_SWIFT_NAME(confirm(searchForBills:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  searchForBillsIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveBillPayeeForSearchForBills:(INSearchForBillsIntent *)intent
+                           withCompletion:(void (^)(INBillPayeeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveBillPayee(forSearchForBills:with:));
+
+- (void)resolvePaymentDateRangeForSearchForBills:(INSearchForBillsIntent *)intent
+                                  withCompletion:(void (^)(INDateComponentsRangeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolvePaymentDateRange(forSearchForBills:with:));
+
+- (void)resolveBillTypeForSearchForBills:(INSearchForBillsIntent *)intent
+                          withCompletion:(void (^)(INBillTypeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveBillType(forSearchForBills:with:));
+
+- (void)resolveStatusForSearchForBills:(INSearchForBillsIntent *)intent
+                        withCompletion:(void (^)(INPaymentStatusResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveStatus(forSearchForBills:with:));
+
+- (void)resolveDueDateRangeForSearchForBills:(INSearchForBillsIntent *)intent
+                              withCompletion:(void (^)(INDateComponentsRangeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveDueDateRange(forSearchForBills:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForBillsIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForBillsIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForBillsIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForBillsIntentResponse.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,41 @@
+//
+//  INSearchForBillsIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+@class INBillDetails;
+
+typedef NS_ENUM(NSInteger, INSearchForBillsIntentResponseCode) {
+    INSearchForBillsIntentResponseCodeUnspecified = 0,
+    INSearchForBillsIntentResponseCodeReady,
+    INSearchForBillsIntentResponseCodeInProgress,
+    INSearchForBillsIntentResponseCodeSuccess,
+    INSearchForBillsIntentResponseCodeFailure,
+    INSearchForBillsIntentResponseCodeFailureRequiringAppLaunch,
+    INSearchForBillsIntentResponseCodeFailureCredentialsUnverified,
+    INSearchForBillsIntentResponseCodeFailureBillNotFound,
+} API_AVAILABLE(ios(10.3), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.3), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INSearchForBillsIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INSearchForBillsIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INSearchForBillsIntentResponseCode code;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INBillDetails *> *bills;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntent.h	2017-01-13 03:41:34.000000000 -0500
@@ -0,0 +1,144 @@
+//
+//  INSearchForMessagesIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INConditionalOperator.h>
+#import <Intents/INMessageAttributeOptions.h>
+
+@class INPerson;
+@class INPersonResolutionResult;
+@class INMessageAttributeOptionsResolutionResult;
+@class INDateComponentsRange;
+@class INDateComponentsRangeResolutionResult;
+@class INStringResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+@interface INSearchForMessagesIntent : INIntent
+
+- (instancetype)initWithRecipients:(nullable NSArray<INPerson *> *)recipients
+                           senders:(nullable NSArray<INPerson *> *)senders
+                       searchTerms:(nullable NSArray<NSString *> *)searchTerms
+                        attributes:(INMessageAttributeOptions)attributes
+                     dateTimeRange:(nullable INDateComponentsRange *)dateTimeRange
+                       identifiers:(nullable NSArray<NSString *> *)identifiers
+           notificationIdentifiers:(nullable NSArray<NSString *> *)notificationIdentifiers
+                        groupNames:(nullable NSArray<NSString *> *)groupNames NS_DESIGNATED_INITIALIZER;
+
+// Contact that received the messages to be found.
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INPerson *> *recipients;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INConditionalOperator recipientsOperator;
+
+// Sender of the messages to be found.
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INPerson *> *senders;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INConditionalOperator sendersOperator;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<NSString *> *searchTerms;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INConditionalOperator searchTermsOperator;
+
+// Attributes of the message to be found.
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INMessageAttributeOptions attributes;
+
+// Time range in which to search for the message.
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INDateComponentsRange *dateTimeRange;
+
+// If available, the identifier of a particular message to be found.
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<NSString *> *identifiers;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INConditionalOperator identifiersOperator;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<NSString *> *notificationIdentifiers;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INConditionalOperator notificationIdentifiersOperator;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<NSString *> *groupNames;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INConditionalOperator groupNamesOperator;
+
+@end
+
+@class INSearchForMessagesIntentResponse;
+
+/*!
+ @brief Protocol to declare support for handling an INSearchForMessagesIntent 
+ @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+@protocol INSearchForMessagesIntentHandling <NSObject>
+
+@required
+
+/*!
+ @brief handling method
+
+ @abstract Execute the task represented by the INSearchForMessagesIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  searchForMessagesIntent The input intent
+ @param  completion The response handling block takes a INSearchForMessagesIntentResponse containing the details of the result of having executed the intent
+
+ @see  INSearchForMessagesIntentResponse
+ */
+
+- (void)handleSearchForMessages:(INSearchForMessagesIntent *)intent
+                     completion:(void (^)(INSearchForMessagesIntentResponse *response))completion NS_SWIFT_NAME(handle(searchForMessages:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  searchForMessagesIntent The input intent
+ @param  completion The response block contains an INSearchForMessagesIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INSearchForMessagesIntentResponse
+
+ */
+
+- (void)confirmSearchForMessages:(INSearchForMessagesIntent *)intent
+                      completion:(void (^)(INSearchForMessagesIntentResponse *response))completion NS_SWIFT_NAME(confirm(searchForMessages:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  searchForMessagesIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveRecipientsForSearchForMessages:(INSearchForMessagesIntent *)intent
+                               withCompletion:(void (^)(NSArray<INPersonResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolveRecipients(forSearchForMessages:with:));
+
+- (void)resolveSendersForSearchForMessages:(INSearchForMessagesIntent *)intent
+                            withCompletion:(void (^)(NSArray<INPersonResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolveSenders(forSearchForMessages:with:));
+
+- (void)resolveAttributesForSearchForMessages:(INSearchForMessagesIntent *)intent
+                               withCompletion:(void (^)(INMessageAttributeOptionsResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveAttributes(forSearchForMessages:with:));
+
+- (void)resolveDateTimeRangeForSearchForMessages:(INSearchForMessagesIntent *)intent
+                                  withCompletion:(void (^)(INDateComponentsRangeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveDateTimeRange(forSearchForMessages:with:));
+
+- (void)resolveGroupNamesForSearchForMessages:(INSearchForMessagesIntent *)intent
+                               withCompletion:(void (^)(NSArray<INStringResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolveGroupNames(forSearchForMessages:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntentResponse.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,39 @@
+//
+//  INSearchForMessagesIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+@class INMessage;
+
+typedef NS_ENUM(NSInteger, INSearchForMessagesIntentResponseCode) {
+    INSearchForMessagesIntentResponseCodeUnspecified = 0,
+    INSearchForMessagesIntentResponseCodeReady,
+    INSearchForMessagesIntentResponseCodeInProgress,
+    INSearchForMessagesIntentResponseCodeSuccess,
+    INSearchForMessagesIntentResponseCodeFailure,
+    INSearchForMessagesIntentResponseCodeFailureRequiringAppLaunch,
+    INSearchForMessagesIntentResponseCodeFailureMessageServiceNotAvailable,
+} API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2));
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+@interface INSearchForMessagesIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INSearchForMessagesIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INSearchForMessagesIntentResponseCode code;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INMessage *> *messages;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForPhotosIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForPhotosIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForPhotosIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForPhotosIntent.h	2017-01-12 20:09:32.000000000 -0500
@@ -0,0 +1,137 @@
+//
+//  INSearchForPhotosIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INConditionalOperator.h>
+#import <Intents/INPhotoAttributeOptions.h>
+
+@class INDateComponentsRange;
+@class INDateComponentsRangeResolutionResult;
+@class CLPlacemark;
+@class INPlacemarkResolutionResult;
+@class INStringResolutionResult;
+@class INPerson;
+@class INPersonResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INSearchForPhotosIntent : INIntent
+
+- (instancetype)initWithDateCreated:(nullable INDateComponentsRange *)dateCreated
+                    locationCreated:(nullable CLPlacemark *)locationCreated
+                          albumName:(nullable NSString *)albumName
+                        searchTerms:(nullable NSArray<NSString *> *)searchTerms
+                 includedAttributes:(INPhotoAttributeOptions)includedAttributes
+                 excludedAttributes:(INPhotoAttributeOptions)excludedAttributes
+                      peopleInPhoto:(nullable NSArray<INPerson *> *)peopleInPhoto NS_DESIGNATED_INITIALIZER;
+
+// Search for photos created in the specified date interval.
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INDateComponentsRange *dateCreated;
+
+// Search for photos taken at the specified location.
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) CLPlacemark *locationCreated;
+
+// Search for photos contained in albums matching this name.
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *albumName;
+
+// Search for photos with keywords, names, descriptions, etc. that match these search terms.
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<NSString *> *searchTerms;
+
+// Describes how to combine the contents of the searchTerm array.
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INConditionalOperator searchTermsOperator;
+
+// When specified, only match photos of the given types.
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INPhotoAttributeOptions includedAttributes;
+
+// When specified, do not match photos of the given types.
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INPhotoAttributeOptions excludedAttributes;
+
+// INPerson objects that should be present in the matched photos, dependent on the peopleInPhotoOperator.
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INPerson *> *peopleInPhoto;
+
+// Describes how to combine the contents of the peopleInPhoto array.
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INConditionalOperator peopleInPhotoOperator;
+
+@end
+
+@class INSearchForPhotosIntentResponse;
+
+/*!
+ @brief Protocol to declare support for handling an INSearchForPhotosIntent 
+ @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@protocol INSearchForPhotosIntentHandling <NSObject>
+
+@required
+
+/*!
+ @brief handling method
+
+ @abstract Execute the task represented by the INSearchForPhotosIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  searchForPhotosIntent The input intent
+ @param  completion The response handling block takes a INSearchForPhotosIntentResponse containing the details of the result of having executed the intent
+
+ @see  INSearchForPhotosIntentResponse
+ */
+
+- (void)handleSearchForPhotos:(INSearchForPhotosIntent *)intent
+                   completion:(void (^)(INSearchForPhotosIntentResponse *response))completion NS_SWIFT_NAME(handle(searchForPhotos:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  searchForPhotosIntent The input intent
+ @param  completion The response block contains an INSearchForPhotosIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INSearchForPhotosIntentResponse
+
+ */
+
+- (void)confirmSearchForPhotos:(INSearchForPhotosIntent *)intent
+                    completion:(void (^)(INSearchForPhotosIntentResponse *response))completion NS_SWIFT_NAME(confirm(searchForPhotos:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  searchForPhotosIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveDateCreatedForSearchForPhotos:(INSearchForPhotosIntent *)intent
+                              withCompletion:(void (^)(INDateComponentsRangeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveDateCreated(forSearchForPhotos:with:));
+
+- (void)resolveLocationCreatedForSearchForPhotos:(INSearchForPhotosIntent *)intent
+                                  withCompletion:(void (^)(INPlacemarkResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveLocationCreated(forSearchForPhotos:with:));
+
+- (void)resolveAlbumNameForSearchForPhotos:(INSearchForPhotosIntent *)intent
+                            withCompletion:(void (^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveAlbumName(forSearchForPhotos:with:));
+
+- (void)resolvePeopleInPhotoForSearchForPhotos:(INSearchForPhotosIntent *)intent
+                                withCompletion:(void (^)(NSArray<INPersonResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolvePeopleInPhoto(forSearchForPhotos:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForPhotosIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForPhotosIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForPhotosIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForPhotosIntentResponse.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,37 @@
+//
+//  INSearchForPhotosIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+typedef NS_ENUM(NSInteger, INSearchForPhotosIntentResponseCode) {
+    INSearchForPhotosIntentResponseCodeUnspecified = 0,
+    INSearchForPhotosIntentResponseCodeReady,
+    INSearchForPhotosIntentResponseCodeContinueInApp,
+    INSearchForPhotosIntentResponseCodeFailure,
+    INSearchForPhotosIntentResponseCodeFailureRequiringAppLaunch,
+    INSearchForPhotosIntentResponseCodeFailureAppConfigurationRequired,
+} API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INSearchForPhotosIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INSearchForPhotosIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INSearchForPhotosIntentResponseCode code;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *searchResultsCount NS_REFINED_FOR_SWIFT;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntent.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,110 @@
+//
+//  INSendMessageIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+@class INPerson;
+@class INPersonResolutionResult;
+@class INStringResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+@interface INSendMessageIntent : INIntent
+
+- (instancetype)initWithRecipients:(nullable NSArray<INPerson *> *)recipients
+                           content:(nullable NSString *)content
+                         groupName:(nullable NSString *)groupName
+                       serviceName:(nullable NSString *)serviceName
+                            sender:(nullable INPerson *)sender NS_DESIGNATED_INITIALIZER;
+
+// Contacts to whom the message should be sent.
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INPerson *> *recipients;
+
+// Body text of the message.
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *content;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *groupName;
+
+// Specified service for the message.
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *serviceName;
+
+// The person, or account, sending the message.
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INPerson *sender;
+
+@end
+
+@class INSendMessageIntentResponse;
+
+/*!
+ @brief Protocol to declare support for handling an INSendMessageIntent 
+ @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+@protocol INSendMessageIntentHandling <NSObject>
+
+@required
+
+/*!
+ @brief handling method
+
+ @abstract Execute the task represented by the INSendMessageIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  sendMessageIntent The input intent
+ @param  completion The response handling block takes a INSendMessageIntentResponse containing the details of the result of having executed the intent
+
+ @see  INSendMessageIntentResponse
+ */
+
+- (void)handleSendMessage:(INSendMessageIntent *)intent
+               completion:(void (^)(INSendMessageIntentResponse *response))completion NS_SWIFT_NAME(handle(sendMessage:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  sendMessageIntent The input intent
+ @param  completion The response block contains an INSendMessageIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INSendMessageIntentResponse
+
+ */
+
+- (void)confirmSendMessage:(INSendMessageIntent *)intent
+                completion:(void (^)(INSendMessageIntentResponse *response))completion NS_SWIFT_NAME(confirm(sendMessage:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  sendMessageIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveRecipientsForSendMessage:(INSendMessageIntent *)intent
+                         withCompletion:(void (^)(NSArray<INPersonResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolveRecipients(forSendMessage:with:));
+
+- (void)resolveContentForSendMessage:(INSendMessageIntent *)intent
+                      withCompletion:(void (^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveContent(forSendMessage:with:));
+
+- (void)resolveGroupNameForSendMessage:(INSendMessageIntent *)intent
+                        withCompletion:(void (^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveGroupName(forSendMessage:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntentResponse.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,35 @@
+//
+//  INSendMessageIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+typedef NS_ENUM(NSInteger, INSendMessageIntentResponseCode) {
+    INSendMessageIntentResponseCodeUnspecified = 0,
+    INSendMessageIntentResponseCodeReady,
+    INSendMessageIntentResponseCodeInProgress,
+    INSendMessageIntentResponseCodeSuccess,
+    INSendMessageIntentResponseCodeFailure,
+    INSendMessageIntentResponseCodeFailureRequiringAppLaunch,
+    INSendMessageIntentResponseCodeFailureMessageServiceNotAvailable,
+} API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2));
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+@interface INSendMessageIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INSendMessageIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INSendMessageIntentResponseCode code;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendPaymentIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendPaymentIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendPaymentIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendPaymentIntent.h	2017-01-13 03:41:34.000000000 -0500
@@ -0,0 +1,104 @@
+//
+//  INSendPaymentIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+@class INPerson;
+@class INPersonResolutionResult;
+@class INCurrencyAmount;
+@class INCurrencyAmountResolutionResult;
+@class INStringResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INSendPaymentIntent : INIntent
+
+- (instancetype)initWithPayee:(nullable INPerson *)payee
+               currencyAmount:(nullable INCurrencyAmount *)currencyAmount
+                         note:(nullable NSString *)note NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INPerson *payee;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INCurrencyAmount *currencyAmount;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *note;
+
+@end
+
+@class INSendPaymentIntentResponse;
+
+/*!
+ @brief Protocol to declare support for handling an INSendPaymentIntent 
+ @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@protocol INSendPaymentIntentHandling <NSObject>
+
+@required
+
+/*!
+ @brief handling method
+
+ @abstract Execute the task represented by the INSendPaymentIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  sendPaymentIntent The input intent
+ @param  completion The response handling block takes a INSendPaymentIntentResponse containing the details of the result of having executed the intent
+
+ @see  INSendPaymentIntentResponse
+ */
+
+- (void)handleSendPayment:(INSendPaymentIntent *)intent
+               completion:(void (^)(INSendPaymentIntentResponse *response))completion NS_SWIFT_NAME(handle(sendPayment:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  sendPaymentIntent The input intent
+ @param  completion The response block contains an INSendPaymentIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INSendPaymentIntentResponse
+
+ */
+
+- (void)confirmSendPayment:(INSendPaymentIntent *)intent
+                completion:(void (^)(INSendPaymentIntentResponse *response))completion NS_SWIFT_NAME(confirm(sendPayment:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  sendPaymentIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolvePayeeForSendPayment:(INSendPaymentIntent *)intent
+                    withCompletion:(void (^)(INPersonResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolvePayee(forSendPayment:with:));
+
+- (void)resolveCurrencyAmountForSendPayment:(INSendPaymentIntent *)intent
+                             withCompletion:(void (^)(INCurrencyAmountResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveCurrencyAmount(forSendPayment:with:));
+
+- (void)resolveNoteForSendPayment:(INSendPaymentIntent *)intent
+                   withCompletion:(void (^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveNote(forSendPayment:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendPaymentIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendPaymentIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendPaymentIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendPaymentIntentResponse.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,45 @@
+//
+//  INSendPaymentIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+@class INPaymentRecord;
+
+typedef NS_ENUM(NSInteger, INSendPaymentIntentResponseCode) {
+    INSendPaymentIntentResponseCodeUnspecified = 0,
+    INSendPaymentIntentResponseCodeReady,
+    INSendPaymentIntentResponseCodeInProgress,
+    INSendPaymentIntentResponseCodeSuccess,
+    INSendPaymentIntentResponseCodeFailure,
+    INSendPaymentIntentResponseCodeFailureRequiringAppLaunch,
+    INSendPaymentIntentResponseCodeFailureCredentialsUnverified,
+    INSendPaymentIntentResponseCodeFailurePaymentsAmountBelowMinimum,
+    INSendPaymentIntentResponseCodeFailurePaymentsAmountAboveMaximum,
+    INSendPaymentIntentResponseCodeFailurePaymentsCurrencyUnsupported,
+    INSendPaymentIntentResponseCodeFailureInsufficientFunds,
+    INSendPaymentIntentResponseCodeFailureNoBankAccount,
+} API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INSendPaymentIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INSendPaymentIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INSendPaymentIntentResponseCode code;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INPaymentRecord *paymentRecord;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetAudioSourceInCarIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetAudioSourceInCarIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetAudioSourceInCarIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetAudioSourceInCarIntent.h	2017-01-13 03:41:34.000000000 -0500
@@ -0,0 +1,98 @@
+//
+//  INSetAudioSourceInCarIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INCarAudioSource.h>
+#import <Intents/INRelativeReference.h>
+
+@class INCarAudioSourceResolutionResult;
+@class INRelativeReferenceResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(watchos, macosx)
+@interface INSetAudioSourceInCarIntent : INIntent
+
+- (instancetype)initWithAudioSource:(INCarAudioSource)audioSource
+       relativeAudioSourceReference:(INRelativeReference)relativeAudioSourceReference NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INCarAudioSource audioSource;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INRelativeReference relativeAudioSourceReference;
+
+@end
+
+@class INSetAudioSourceInCarIntentResponse;
+
+/*!
+ @brief Protocol to declare support for handling an INSetAudioSourceInCarIntent 
+ @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(watchos, macosx)
+@protocol INSetAudioSourceInCarIntentHandling <NSObject>
+
+@required
+
+/*!
+ @brief handling method
+
+ @abstract Execute the task represented by the INSetAudioSourceInCarIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  setAudioSourceInCarIntent The input intent
+ @param  completion The response handling block takes a INSetAudioSourceInCarIntentResponse containing the details of the result of having executed the intent
+
+ @see  INSetAudioSourceInCarIntentResponse
+ */
+
+- (void)handleSetAudioSourceInCar:(INSetAudioSourceInCarIntent *)intent
+                       completion:(void (^)(INSetAudioSourceInCarIntentResponse *response))completion NS_SWIFT_NAME(handle(setAudioSourceInCar:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  setAudioSourceInCarIntent The input intent
+ @param  completion The response block contains an INSetAudioSourceInCarIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INSetAudioSourceInCarIntentResponse
+
+ */
+
+- (void)confirmSetAudioSourceInCar:(INSetAudioSourceInCarIntent *)intent
+                        completion:(void (^)(INSetAudioSourceInCarIntentResponse *response))completion NS_SWIFT_NAME(confirm(setAudioSourceInCar:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  setAudioSourceInCarIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveAudioSourceForSetAudioSourceInCar:(INSetAudioSourceInCarIntent *)intent
+                                  withCompletion:(void (^)(INCarAudioSourceResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveAudioSource(forSetAudioSourceInCar:with:));
+
+- (void)resolveRelativeAudioSourceReferenceForSetAudioSourceInCar:(INSetAudioSourceInCarIntent *)intent
+                                                   withCompletion:(void (^)(INRelativeReferenceResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveRelativeAudioSourceReference(forSetAudioSourceInCar:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetAudioSourceInCarIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetAudioSourceInCarIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetAudioSourceInCarIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetAudioSourceInCarIntentResponse.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,35 @@
+//
+//  INSetAudioSourceInCarIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+typedef NS_ENUM(NSInteger, INSetAudioSourceInCarIntentResponseCode) {
+    INSetAudioSourceInCarIntentResponseCodeUnspecified = 0,
+    INSetAudioSourceInCarIntentResponseCodeReady,
+    INSetAudioSourceInCarIntentResponseCodeInProgress,
+    INSetAudioSourceInCarIntentResponseCodeSuccess,
+    INSetAudioSourceInCarIntentResponseCodeFailure,
+    INSetAudioSourceInCarIntentResponseCodeFailureRequiringAppLaunch,
+} API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(watchos, macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(watchos, macosx)
+@interface INSetAudioSourceInCarIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INSetAudioSourceInCarIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INSetAudioSourceInCarIntentResponseCode code;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetCarLockStatusIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetCarLockStatusIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetCarLockStatusIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetCarLockStatusIntent.h	2017-01-13 03:41:34.000000000 -0500
@@ -0,0 +1,96 @@
+//
+//  INSetCarLockStatusIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+@class INBooleanResolutionResult;
+@class INSpeakableString;
+@class INSpeakableStringResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.3), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INSetCarLockStatusIntent : INIntent
+
+- (instancetype)initWithLocked:(nullable NSNumber *)locked
+                       carName:(nullable INSpeakableString *)carName NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *locked NS_REFINED_FOR_SWIFT;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpeakableString *carName;
+
+@end
+
+@class INSetCarLockStatusIntentResponse;
+
+/*!
+ @brief Protocol to declare support for handling an INSetCarLockStatusIntent 
+ @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(10.3), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@protocol INSetCarLockStatusIntentHandling <NSObject>
+
+@required
+
+/*!
+ @brief handling method
+
+ @abstract Execute the task represented by the INSetCarLockStatusIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  setCarLockStatusIntent The input intent
+ @param  completion The response handling block takes a INSetCarLockStatusIntentResponse containing the details of the result of having executed the intent
+
+ @see  INSetCarLockStatusIntentResponse
+ */
+
+- (void)handleSetCarLockStatus:(INSetCarLockStatusIntent *)intent
+                    completion:(void (^)(INSetCarLockStatusIntentResponse *response))completion NS_SWIFT_NAME(handle(setCarLockStatus:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  setCarLockStatusIntent The input intent
+ @param  completion The response block contains an INSetCarLockStatusIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INSetCarLockStatusIntentResponse
+
+ */
+
+- (void)confirmSetCarLockStatus:(INSetCarLockStatusIntent *)intent
+                     completion:(void (^)(INSetCarLockStatusIntentResponse *response))completion NS_SWIFT_NAME(confirm(setCarLockStatus:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  setCarLockStatusIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveLockedForSetCarLockStatus:(INSetCarLockStatusIntent *)intent
+                          withCompletion:(void (^)(INBooleanResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveLocked(forSetCarLockStatus:with:));
+
+- (void)resolveCarNameForSetCarLockStatus:(INSetCarLockStatusIntent *)intent
+                           withCompletion:(void (^)(INSpeakableStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveCarName(forSetCarLockStatus:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetCarLockStatusIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetCarLockStatusIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetCarLockStatusIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetCarLockStatusIntentResponse.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,35 @@
+//
+//  INSetCarLockStatusIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+typedef NS_ENUM(NSInteger, INSetCarLockStatusIntentResponseCode) {
+    INSetCarLockStatusIntentResponseCodeUnspecified = 0,
+    INSetCarLockStatusIntentResponseCodeReady,
+    INSetCarLockStatusIntentResponseCodeInProgress,
+    INSetCarLockStatusIntentResponseCodeSuccess,
+    INSetCarLockStatusIntentResponseCodeFailure,
+    INSetCarLockStatusIntentResponseCodeFailureRequiringAppLaunch,
+} API_AVAILABLE(ios(10.3), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.3), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INSetCarLockStatusIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INSetCarLockStatusIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INSetCarLockStatusIntentResponseCode code;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetClimateSettingsInCarIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetClimateSettingsInCarIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetClimateSettingsInCarIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetClimateSettingsInCarIntent.h	2017-01-12 19:58:56.000000000 -0500
@@ -0,0 +1,158 @@
+//
+//  INSetClimateSettingsInCarIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INCarAirCirculationMode.h>
+#import <Intents/INCarSeat.h>
+#import <Intents/INRelativeSetting.h>
+
+@class INBooleanResolutionResult;
+@class INCarAirCirculationModeResolutionResult;
+@class INIntegerResolutionResult;
+@class INDoubleResolutionResult;
+@class INRelativeSettingResolutionResult;
+@class INTemperatureResolutionResult;
+@class INCarSeatResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(watchos, macosx)
+@interface INSetClimateSettingsInCarIntent : INIntent
+
+- (instancetype)initWithEnableFan:(nullable NSNumber *)enableFan
+             enableAirConditioner:(nullable NSNumber *)enableAirConditioner
+             enableClimateControl:(nullable NSNumber *)enableClimateControl
+                   enableAutoMode:(nullable NSNumber *)enableAutoMode
+               airCirculationMode:(INCarAirCirculationMode)airCirculationMode
+                    fanSpeedIndex:(nullable NSNumber *)fanSpeedIndex
+               fanSpeedPercentage:(nullable NSNumber *)fanSpeedPercentage
+          relativeFanSpeedSetting:(INRelativeSetting)relativeFanSpeedSetting
+                      temperature:(nullable NSMeasurement<NSUnitTemperature *> *)temperature
+       relativeTemperatureSetting:(INRelativeSetting)relativeTemperatureSetting
+                      climateZone:(INCarSeat)climateZone NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *enableFan NS_REFINED_FOR_SWIFT;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *enableAirConditioner NS_REFINED_FOR_SWIFT;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *enableClimateControl NS_REFINED_FOR_SWIFT;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *enableAutoMode NS_REFINED_FOR_SWIFT;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INCarAirCirculationMode airCirculationMode;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *fanSpeedIndex NS_REFINED_FOR_SWIFT;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *fanSpeedPercentage NS_REFINED_FOR_SWIFT;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INRelativeSetting relativeFanSpeedSetting;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSMeasurement<NSUnitTemperature *> *temperature;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INRelativeSetting relativeTemperatureSetting;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INCarSeat climateZone;
+
+@end
+
+@class INSetClimateSettingsInCarIntentResponse;
+
+/*!
+ @brief Protocol to declare support for handling an INSetClimateSettingsInCarIntent 
+ @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(watchos, macosx)
+@protocol INSetClimateSettingsInCarIntentHandling <NSObject>
+
+@required
+
+/*!
+ @brief handling method
+
+ @abstract Execute the task represented by the INSetClimateSettingsInCarIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  setClimateSettingsInCarIntent The input intent
+ @param  completion The response handling block takes a INSetClimateSettingsInCarIntentResponse containing the details of the result of having executed the intent
+
+ @see  INSetClimateSettingsInCarIntentResponse
+ */
+
+- (void)handleSetClimateSettingsInCar:(INSetClimateSettingsInCarIntent *)intent
+                           completion:(void (^)(INSetClimateSettingsInCarIntentResponse *response))completion NS_SWIFT_NAME(handle(setClimateSettingsInCar:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  setClimateSettingsInCarIntent The input intent
+ @param  completion The response block contains an INSetClimateSettingsInCarIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INSetClimateSettingsInCarIntentResponse
+
+ */
+
+- (void)confirmSetClimateSettingsInCar:(INSetClimateSettingsInCarIntent *)intent
+                            completion:(void (^)(INSetClimateSettingsInCarIntentResponse *response))completion NS_SWIFT_NAME(confirm(setClimateSettingsInCar:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  setClimateSettingsInCarIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveEnableFanForSetClimateSettingsInCar:(INSetClimateSettingsInCarIntent *)intent
+                                    withCompletion:(void (^)(INBooleanResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveEnableFan(forSetClimateSettingsInCar:with:));
+
+- (void)resolveEnableAirConditionerForSetClimateSettingsInCar:(INSetClimateSettingsInCarIntent *)intent
+                                               withCompletion:(void (^)(INBooleanResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveEnableAirConditioner(forSetClimateSettingsInCar:with:));
+
+- (void)resolveEnableClimateControlForSetClimateSettingsInCar:(INSetClimateSettingsInCarIntent *)intent
+                                               withCompletion:(void (^)(INBooleanResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveEnableClimateControl(forSetClimateSettingsInCar:with:));
+
+- (void)resolveEnableAutoModeForSetClimateSettingsInCar:(INSetClimateSettingsInCarIntent *)intent
+                                         withCompletion:(void (^)(INBooleanResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveEnableAutoMode(forSetClimateSettingsInCar:with:));
+
+- (void)resolveAirCirculationModeForSetClimateSettingsInCar:(INSetClimateSettingsInCarIntent *)intent
+                                             withCompletion:(void (^)(INCarAirCirculationModeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveAirCirculationMode(forSetClimateSettingsInCar:with:));
+
+- (void)resolveFanSpeedIndexForSetClimateSettingsInCar:(INSetClimateSettingsInCarIntent *)intent
+                                        withCompletion:(void (^)(INIntegerResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveFanSpeedIndex(forSetClimateSettingsInCar:with:));
+
+- (void)resolveFanSpeedPercentageForSetClimateSettingsInCar:(INSetClimateSettingsInCarIntent *)intent
+                                             withCompletion:(void (^)(INDoubleResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveFanSpeedPercentage(forSetClimateSettingsInCar:with:));
+
+- (void)resolveRelativeFanSpeedSettingForSetClimateSettingsInCar:(INSetClimateSettingsInCarIntent *)intent
+                                                  withCompletion:(void (^)(INRelativeSettingResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveRelativeFanSpeedSetting(forSetClimateSettingsInCar:with:));
+
+- (void)resolveTemperatureForSetClimateSettingsInCar:(INSetClimateSettingsInCarIntent *)intent
+                                      withCompletion:(void (^)(INTemperatureResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveTemperature(forSetClimateSettingsInCar:with:));
+
+- (void)resolveRelativeTemperatureSettingForSetClimateSettingsInCar:(INSetClimateSettingsInCarIntent *)intent
+                                                     withCompletion:(void (^)(INRelativeSettingResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveRelativeTemperatureSetting(forSetClimateSettingsInCar:with:));
+
+- (void)resolveClimateZoneForSetClimateSettingsInCar:(INSetClimateSettingsInCarIntent *)intent
+                                      withCompletion:(void (^)(INCarSeatResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveClimateZone(forSetClimateSettingsInCar:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetClimateSettingsInCarIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetClimateSettingsInCarIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetClimateSettingsInCarIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetClimateSettingsInCarIntentResponse.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,35 @@
+//
+//  INSetClimateSettingsInCarIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+typedef NS_ENUM(NSInteger, INSetClimateSettingsInCarIntentResponseCode) {
+    INSetClimateSettingsInCarIntentResponseCodeUnspecified = 0,
+    INSetClimateSettingsInCarIntentResponseCodeReady,
+    INSetClimateSettingsInCarIntentResponseCodeInProgress,
+    INSetClimateSettingsInCarIntentResponseCodeSuccess,
+    INSetClimateSettingsInCarIntentResponseCodeFailure,
+    INSetClimateSettingsInCarIntentResponseCodeFailureRequiringAppLaunch,
+} API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(watchos, macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(watchos, macosx)
+@interface INSetClimateSettingsInCarIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INSetClimateSettingsInCarIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INSetClimateSettingsInCarIntentResponseCode code;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetDefrosterSettingsInCarIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetDefrosterSettingsInCarIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetDefrosterSettingsInCarIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetDefrosterSettingsInCarIntent.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,97 @@
+//
+//  INSetDefrosterSettingsInCarIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INCarDefroster.h>
+
+@class INBooleanResolutionResult;
+@class INCarDefrosterResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(watchos, macosx)
+@interface INSetDefrosterSettingsInCarIntent : INIntent
+
+- (instancetype)initWithEnable:(nullable NSNumber *)enable
+                     defroster:(INCarDefroster)defroster NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *enable NS_REFINED_FOR_SWIFT;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INCarDefroster defroster;
+
+@end
+
+@class INSetDefrosterSettingsInCarIntentResponse;
+
+/*!
+ @brief Protocol to declare support for handling an INSetDefrosterSettingsInCarIntent 
+ @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(watchos, macosx)
+@protocol INSetDefrosterSettingsInCarIntentHandling <NSObject>
+
+@required
+
+/*!
+ @brief handling method
+
+ @abstract Execute the task represented by the INSetDefrosterSettingsInCarIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  setDefrosterSettingsInCarIntent The input intent
+ @param  completion The response handling block takes a INSetDefrosterSettingsInCarIntentResponse containing the details of the result of having executed the intent
+
+ @see  INSetDefrosterSettingsInCarIntentResponse
+ */
+
+- (void)handleSetDefrosterSettingsInCar:(INSetDefrosterSettingsInCarIntent *)intent
+                             completion:(void (^)(INSetDefrosterSettingsInCarIntentResponse *response))completion NS_SWIFT_NAME(handle(setDefrosterSettingsInCar:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  setDefrosterSettingsInCarIntent The input intent
+ @param  completion The response block contains an INSetDefrosterSettingsInCarIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INSetDefrosterSettingsInCarIntentResponse
+
+ */
+
+- (void)confirmSetDefrosterSettingsInCar:(INSetDefrosterSettingsInCarIntent *)intent
+                              completion:(void (^)(INSetDefrosterSettingsInCarIntentResponse *response))completion NS_SWIFT_NAME(confirm(setDefrosterSettingsInCar:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  setDefrosterSettingsInCarIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveEnableForSetDefrosterSettingsInCar:(INSetDefrosterSettingsInCarIntent *)intent
+                                   withCompletion:(void (^)(INBooleanResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveEnable(forSetDefrosterSettingsInCar:with:));
+
+- (void)resolveDefrosterForSetDefrosterSettingsInCar:(INSetDefrosterSettingsInCarIntent *)intent
+                                      withCompletion:(void (^)(INCarDefrosterResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveDefroster(forSetDefrosterSettingsInCar:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetDefrosterSettingsInCarIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetDefrosterSettingsInCarIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetDefrosterSettingsInCarIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetDefrosterSettingsInCarIntentResponse.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,35 @@
+//
+//  INSetDefrosterSettingsInCarIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+typedef NS_ENUM(NSInteger, INSetDefrosterSettingsInCarIntentResponseCode) {
+    INSetDefrosterSettingsInCarIntentResponseCodeUnspecified = 0,
+    INSetDefrosterSettingsInCarIntentResponseCodeReady,
+    INSetDefrosterSettingsInCarIntentResponseCodeInProgress,
+    INSetDefrosterSettingsInCarIntentResponseCodeSuccess,
+    INSetDefrosterSettingsInCarIntentResponseCodeFailure,
+    INSetDefrosterSettingsInCarIntentResponseCodeFailureRequiringAppLaunch,
+} API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(watchos, macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(watchos, macosx)
+@interface INSetDefrosterSettingsInCarIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INSetDefrosterSettingsInCarIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INSetDefrosterSettingsInCarIntentResponseCode code;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetMessageAttributeIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetMessageAttributeIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetMessageAttributeIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetMessageAttributeIntent.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,94 @@
+//
+//  INSetMessageAttributeIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INMessageAttribute.h>
+
+@class INStringResolutionResult;
+@class INMessageAttributeResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.12), ios(10.0))
+API_UNAVAILABLE(watchos)
+@interface INSetMessageAttributeIntent : INIntent
+
+- (instancetype)initWithIdentifiers:(nullable NSArray<NSString *> *)identifiers
+                          attribute:(INMessageAttribute)attribute NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<NSString *> *identifiers;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INMessageAttribute attribute;
+
+@end
+
+@class INSetMessageAttributeIntentResponse;
+
+/*!
+ @brief Protocol to declare support for handling an INSetMessageAttributeIntent 
+ @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(macosx(10.12), ios(10.0))
+API_UNAVAILABLE(watchos)
+@protocol INSetMessageAttributeIntentHandling <NSObject>
+
+@required
+
+/*!
+ @brief handling method
+
+ @abstract Execute the task represented by the INSetMessageAttributeIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  setMessageAttributeIntent The input intent
+ @param  completion The response handling block takes a INSetMessageAttributeIntentResponse containing the details of the result of having executed the intent
+
+ @see  INSetMessageAttributeIntentResponse
+ */
+
+- (void)handleSetMessageAttribute:(INSetMessageAttributeIntent *)intent
+                       completion:(void (^)(INSetMessageAttributeIntentResponse *response))completion NS_SWIFT_NAME(handle(setMessageAttribute:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  setMessageAttributeIntent The input intent
+ @param  completion The response block contains an INSetMessageAttributeIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INSetMessageAttributeIntentResponse
+
+ */
+
+- (void)confirmSetMessageAttribute:(INSetMessageAttributeIntent *)intent
+                        completion:(void (^)(INSetMessageAttributeIntentResponse *response))completion NS_SWIFT_NAME(confirm(setMessageAttribute:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  setMessageAttributeIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveAttributeForSetMessageAttribute:(INSetMessageAttributeIntent *)intent
+                                withCompletion:(void (^)(INMessageAttributeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveAttribute(forSetMessageAttribute:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetMessageAttributeIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetMessageAttributeIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetMessageAttributeIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetMessageAttributeIntentResponse.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,37 @@
+//
+//  INSetMessageAttributeIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+typedef NS_ENUM(NSInteger, INSetMessageAttributeIntentResponseCode) {
+    INSetMessageAttributeIntentResponseCodeUnspecified = 0,
+    INSetMessageAttributeIntentResponseCodeReady,
+    INSetMessageAttributeIntentResponseCodeInProgress,
+    INSetMessageAttributeIntentResponseCodeSuccess,
+    INSetMessageAttributeIntentResponseCodeFailure,
+    INSetMessageAttributeIntentResponseCodeFailureRequiringAppLaunch,
+    INSetMessageAttributeIntentResponseCodeFailureMessageNotFound,
+    INSetMessageAttributeIntentResponseCodeFailureMessageAttributeNotSet,
+} API_AVAILABLE(macosx(10.12), ios(10.0)) API_UNAVAILABLE(watchos);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.12), ios(10.0))
+API_UNAVAILABLE(watchos)
+@interface INSetMessageAttributeIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INSetMessageAttributeIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INSetMessageAttributeIntentResponseCode code;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetProfileInCarIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetProfileInCarIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetProfileInCarIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetProfileInCarIntent.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,102 @@
+//
+//  INSetProfileInCarIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+@class INIntegerResolutionResult;
+@class INStringResolutionResult;
+@class INBooleanResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(watchos, macosx)
+@interface INSetProfileInCarIntent : INIntent
+
+- (instancetype)initWithProfileNumber:(nullable NSNumber *)profileNumber
+                          profileName:(nullable NSString *)profileName
+                       defaultProfile:(nullable NSNumber *)defaultProfile NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(10.2));
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *profileNumber NS_REFINED_FOR_SWIFT;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *profileName API_AVAILABLE(ios(10.2));
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *defaultProfile NS_REFINED_FOR_SWIFT;
+
+@end
+
+@class INSetProfileInCarIntentResponse;
+
+/*!
+ @brief Protocol to declare support for handling an INSetProfileInCarIntent 
+ @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(watchos, macosx)
+@protocol INSetProfileInCarIntentHandling <NSObject>
+
+@required
+
+/*!
+ @brief handling method
+
+ @abstract Execute the task represented by the INSetProfileInCarIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  setProfileInCarIntent The input intent
+ @param  completion The response handling block takes a INSetProfileInCarIntentResponse containing the details of the result of having executed the intent
+
+ @see  INSetProfileInCarIntentResponse
+ */
+
+- (void)handleSetProfileInCar:(INSetProfileInCarIntent *)intent
+                   completion:(void (^)(INSetProfileInCarIntentResponse *response))completion NS_SWIFT_NAME(handle(setProfileInCar:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  setProfileInCarIntent The input intent
+ @param  completion The response block contains an INSetProfileInCarIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INSetProfileInCarIntentResponse
+
+ */
+
+- (void)confirmSetProfileInCar:(INSetProfileInCarIntent *)intent
+                    completion:(void (^)(INSetProfileInCarIntentResponse *response))completion NS_SWIFT_NAME(confirm(setProfileInCar:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  setProfileInCarIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveProfileNumberForSetProfileInCar:(INSetProfileInCarIntent *)intent
+                                withCompletion:(void (^)(INIntegerResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveProfileNumber(forSetProfileInCar:with:));
+
+- (void)resolveProfileNameForSetProfileInCar:(INSetProfileInCarIntent *)intent
+                              withCompletion:(void (^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveProfileName(forSetProfileInCar:with:))API_AVAILABLE(ios(10.2));
+
+- (void)resolveDefaultProfileForSetProfileInCar:(INSetProfileInCarIntent *)intent
+                                 withCompletion:(void (^)(INBooleanResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveDefaultProfile(forSetProfileInCar:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetProfileInCarIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetProfileInCarIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetProfileInCarIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetProfileInCarIntentResponse.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,35 @@
+//
+//  INSetProfileInCarIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+typedef NS_ENUM(NSInteger, INSetProfileInCarIntentResponseCode) {
+    INSetProfileInCarIntentResponseCodeUnspecified = 0,
+    INSetProfileInCarIntentResponseCodeReady,
+    INSetProfileInCarIntentResponseCodeInProgress,
+    INSetProfileInCarIntentResponseCodeSuccess,
+    INSetProfileInCarIntentResponseCodeFailure,
+    INSetProfileInCarIntentResponseCodeFailureRequiringAppLaunch,
+} API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(watchos, macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(watchos, macosx)
+@interface INSetProfileInCarIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INSetProfileInCarIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INSetProfileInCarIntentResponseCode code;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetProfileInCarIntent_Deprecated.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetProfileInCarIntent_Deprecated.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetProfileInCarIntent_Deprecated.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetProfileInCarIntent_Deprecated.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,26 @@
+//
+//  INSetProfileInCarIntent_Deprecated.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#if (defined(TARGET_OS_WATCH) && !TARGET_OS_WATCH)
+
+#import <Intents/INSetProfileInCarIntent.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface INSetProfileInCarIntent (Deprecated)
+
+- (instancetype)initWithProfileNumber:(nullable NSNumber *)profileNumber
+                         profileLabel:(nullable NSString *)profileLabel
+                       defaultProfile:(nullable NSNumber *)defaultProfile API_DEPRECATED("Use `-initWithProfileNumber:profileName:defaultProfile:` method instead.", ios(10.0, 10.2)) API_UNAVAILABLE(watchos) NS_REFINED_FOR_SWIFT;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *profileLabel API_DEPRECATED("Use `profileName` property instead.", ios(10.0, 10.2)) API_UNAVAILABLE(watchos);
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetRadioStationIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetRadioStationIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetRadioStationIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetRadioStationIntent.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,117 @@
+//
+//  INSetRadioStationIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INRadioType.h>
+
+@class INRadioTypeResolutionResult;
+@class INDoubleResolutionResult;
+@class INStringResolutionResult;
+@class INIntegerResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(watchos, macosx)
+@interface INSetRadioStationIntent : INIntent
+
+- (instancetype)initWithRadioType:(INRadioType)radioType
+                        frequency:(nullable NSNumber *)frequency
+                      stationName:(nullable NSString *)stationName
+                          channel:(nullable NSString *)channel
+                     presetNumber:(nullable NSNumber *)presetNumber NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INRadioType radioType;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *frequency NS_REFINED_FOR_SWIFT;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *stationName;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *channel;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *presetNumber NS_REFINED_FOR_SWIFT;
+
+@end
+
+@class INSetRadioStationIntentResponse;
+
+/*!
+ @brief Protocol to declare support for handling an INSetRadioStationIntent 
+ @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(watchos, macosx)
+@protocol INSetRadioStationIntentHandling <NSObject>
+
+@required
+
+/*!
+ @brief handling method
+
+ @abstract Execute the task represented by the INSetRadioStationIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  setRadioStationIntent The input intent
+ @param  completion The response handling block takes a INSetRadioStationIntentResponse containing the details of the result of having executed the intent
+
+ @see  INSetRadioStationIntentResponse
+ */
+
+- (void)handleSetRadioStation:(INSetRadioStationIntent *)intent
+                   completion:(void (^)(INSetRadioStationIntentResponse *response))completion NS_SWIFT_NAME(handle(setRadioStation:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  setRadioStationIntent The input intent
+ @param  completion The response block contains an INSetRadioStationIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INSetRadioStationIntentResponse
+
+ */
+
+- (void)confirmSetRadioStation:(INSetRadioStationIntent *)intent
+                    completion:(void (^)(INSetRadioStationIntentResponse *response))completion NS_SWIFT_NAME(confirm(setRadioStation:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  setRadioStationIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveRadioTypeForSetRadioStation:(INSetRadioStationIntent *)intent
+                            withCompletion:(void (^)(INRadioTypeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveRadioType(forSetRadioStation:with:));
+
+- (void)resolveFrequencyForSetRadioStation:(INSetRadioStationIntent *)intent
+                            withCompletion:(void (^)(INDoubleResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveFrequency(forSetRadioStation:with:));
+
+- (void)resolveStationNameForSetRadioStation:(INSetRadioStationIntent *)intent
+                              withCompletion:(void (^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveStationName(forSetRadioStation:with:));
+
+- (void)resolveChannelForSetRadioStation:(INSetRadioStationIntent *)intent
+                          withCompletion:(void (^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveChannel(forSetRadioStation:with:));
+
+- (void)resolvePresetNumberForSetRadioStation:(INSetRadioStationIntent *)intent
+                               withCompletion:(void (^)(INIntegerResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolvePresetNumber(forSetRadioStation:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetRadioStationIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetRadioStationIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetRadioStationIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetRadioStationIntentResponse.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,36 @@
+//
+//  INSetRadioStationIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+typedef NS_ENUM(NSInteger, INSetRadioStationIntentResponseCode) {
+    INSetRadioStationIntentResponseCodeUnspecified = 0,
+    INSetRadioStationIntentResponseCodeReady,
+    INSetRadioStationIntentResponseCodeInProgress,
+    INSetRadioStationIntentResponseCodeSuccess,
+    INSetRadioStationIntentResponseCodeFailure,
+    INSetRadioStationIntentResponseCodeFailureRequiringAppLaunch,
+    INSetRadioStationIntentResponseCodeFailureNotSubscribed,
+} API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(watchos, macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(watchos, macosx)
+@interface INSetRadioStationIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INSetRadioStationIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INSetRadioStationIntentResponseCode code;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetSeatSettingsInCarIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetSeatSettingsInCarIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetSeatSettingsInCarIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetSeatSettingsInCarIntent.h	2017-01-13 03:41:34.000000000 -0500
@@ -0,0 +1,124 @@
+//
+//  INSetSeatSettingsInCarIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INCarSeat.h>
+#import <Intents/INRelativeSetting.h>
+
+@class INBooleanResolutionResult;
+@class INCarSeatResolutionResult;
+@class INIntegerResolutionResult;
+@class INRelativeSettingResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(watchos, macosx)
+@interface INSetSeatSettingsInCarIntent : INIntent
+
+- (instancetype)initWithEnableHeating:(nullable NSNumber *)enableHeating
+                        enableCooling:(nullable NSNumber *)enableCooling
+                        enableMassage:(nullable NSNumber *)enableMassage
+                                 seat:(INCarSeat)seat
+                                level:(nullable NSNumber *)level
+                 relativeLevelSetting:(INRelativeSetting)relativeLevelSetting NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *enableHeating NS_REFINED_FOR_SWIFT;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *enableCooling NS_REFINED_FOR_SWIFT;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *enableMassage NS_REFINED_FOR_SWIFT;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INCarSeat seat;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *level NS_REFINED_FOR_SWIFT;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INRelativeSetting relativeLevelSetting;
+
+@end
+
+@class INSetSeatSettingsInCarIntentResponse;
+
+/*!
+ @brief Protocol to declare support for handling an INSetSeatSettingsInCarIntent 
+ @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(watchos, macosx)
+@protocol INSetSeatSettingsInCarIntentHandling <NSObject>
+
+@required
+
+/*!
+ @brief handling method
+
+ @abstract Execute the task represented by the INSetSeatSettingsInCarIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  setSeatSettingsInCarIntent The input intent
+ @param  completion The response handling block takes a INSetSeatSettingsInCarIntentResponse containing the details of the result of having executed the intent
+
+ @see  INSetSeatSettingsInCarIntentResponse
+ */
+
+- (void)handleSetSeatSettingsInCar:(INSetSeatSettingsInCarIntent *)intent
+                        completion:(void (^)(INSetSeatSettingsInCarIntentResponse *response))completion NS_SWIFT_NAME(handle(setSeatSettingsInCar:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  setSeatSettingsInCarIntent The input intent
+ @param  completion The response block contains an INSetSeatSettingsInCarIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INSetSeatSettingsInCarIntentResponse
+
+ */
+
+- (void)confirmSetSeatSettingsInCar:(INSetSeatSettingsInCarIntent *)intent
+                         completion:(void (^)(INSetSeatSettingsInCarIntentResponse *response))completion NS_SWIFT_NAME(confirm(setSeatSettingsInCar:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  setSeatSettingsInCarIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveEnableHeatingForSetSeatSettingsInCar:(INSetSeatSettingsInCarIntent *)intent
+                                     withCompletion:(void (^)(INBooleanResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveEnableHeating(forSetSeatSettingsInCar:with:));
+
+- (void)resolveEnableCoolingForSetSeatSettingsInCar:(INSetSeatSettingsInCarIntent *)intent
+                                     withCompletion:(void (^)(INBooleanResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveEnableCooling(forSetSeatSettingsInCar:with:));
+
+- (void)resolveEnableMassageForSetSeatSettingsInCar:(INSetSeatSettingsInCarIntent *)intent
+                                     withCompletion:(void (^)(INBooleanResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveEnableMassage(forSetSeatSettingsInCar:with:));
+
+- (void)resolveSeatForSetSeatSettingsInCar:(INSetSeatSettingsInCarIntent *)intent
+                            withCompletion:(void (^)(INCarSeatResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveSeat(forSetSeatSettingsInCar:with:));
+
+- (void)resolveLevelForSetSeatSettingsInCar:(INSetSeatSettingsInCarIntent *)intent
+                             withCompletion:(void (^)(INIntegerResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveLevel(forSetSeatSettingsInCar:with:));
+
+- (void)resolveRelativeLevelSettingForSetSeatSettingsInCar:(INSetSeatSettingsInCarIntent *)intent
+                                            withCompletion:(void (^)(INRelativeSettingResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveRelativeLevelSetting(forSetSeatSettingsInCar:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetSeatSettingsInCarIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetSeatSettingsInCarIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetSeatSettingsInCarIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetSeatSettingsInCarIntentResponse.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,35 @@
+//
+//  INSetSeatSettingsInCarIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+typedef NS_ENUM(NSInteger, INSetSeatSettingsInCarIntentResponseCode) {
+    INSetSeatSettingsInCarIntentResponseCodeUnspecified = 0,
+    INSetSeatSettingsInCarIntentResponseCodeReady,
+    INSetSeatSettingsInCarIntentResponseCodeInProgress,
+    INSetSeatSettingsInCarIntentResponseCodeSuccess,
+    INSetSeatSettingsInCarIntentResponseCodeFailure,
+    INSetSeatSettingsInCarIntentResponseCodeFailureRequiringAppLaunch,
+} API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(watchos, macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(watchos, macosx)
+@interface INSetSeatSettingsInCarIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INSetSeatSettingsInCarIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INSetSeatSettingsInCarIntentResponseCode code;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSiriAuthorizationStatus.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSiriAuthorizationStatus.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSiriAuthorizationStatus.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSiriAuthorizationStatus.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,35 @@
+//
+//  INSiriAuthorizationStatus.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INSiriAuthorizationStatus_h
+#define INSiriAuthorizationStatus_h
+
+/*
+ *  INSiriAuthorizationStatus
+ *
+ *  Discussion:
+ *      Represents the current authorization state of the application.
+ *
+ */
+typedef NS_ENUM(NSInteger, INSiriAuthorizationStatus) {
+    // User has not yet made a choice with regards to this application.
+    INSiriAuthorizationStatusNotDetermined = 0,
+    
+    // This application is not authorized to use Siri services.  Due
+    // to active restrictions on Siri services, the user cannot change
+    // this status, and may not have personally denied authorization.
+    INSiriAuthorizationStatusRestricted,
+    
+    // User has explicitly denied authorization for this application, or
+    // Siri services are disabled in Settings.
+    INSiriAuthorizationStatusDenied,
+    
+    // User has authorized this application to use Siri services.
+    INSiriAuthorizationStatusAuthorized
+} API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+#endif /* INSiriAuthorizationStatus_h */
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakable.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakable.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakable.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakable.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,16 @@
+//
+//  INSpeakable.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+@protocol INSpeakable <NSObject>
+
+@property (readonly, nullable, NS_NONATOMIC_IOSONLY) NSString *spokenPhrase;
+@property (readonly, nullable, NS_NONATOMIC_IOSONLY) NSString *pronunciationHint;
+@property (readonly, nullable, NS_NONATOMIC_IOSONLY) NSString *identifier;
+
+@end
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakableString.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakableString.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakableString.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakableString.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,28 @@
+//
+//  INSpeakableString.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <Intents/INSpeakable.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+@interface INSpeakableString : NSObject <INSpeakable>
+
+- (instancetype)init NS_UNAVAILABLE;
+
+- (instancetype)initWithIdentifier:(NSString *)identifier
+                      spokenPhrase:(NSString *)spokenPhrase
+                 pronunciationHint:(nullable NSString *)pronunciationHint NS_DESIGNATED_INITIALIZER;
+
+- (instancetype)initWithSpokenPhrase:(NSString *)spokenPhrase API_AVAILABLE(ios(10.2), macosx(10.12.2));
+
+@end
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakableStringResolutionResult.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakableStringResolutionResult.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakableStringResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakableStringResolutionResult.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,29 @@
+//
+//  INSpeakableStringResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+@class INSpeakableString;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+@interface INSpeakableStringResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given INSpeakableString. The resolvedString can be different than the original INSpeakableString. This allows app extensions to add a pronunciationHint, or otherwise tweak the string.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedString:(INSpeakableString *)resolvedString NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to disambiguate between the provided strings.
++ (instancetype)disambiguationWithStringsToDisambiguate:(NSArray<INSpeakableString *> *)stringsToDisambiguate NS_SWIFT_NAME(disambiguation(with:));
+
+// This resolution result is to ask Siri to confirm if this is the string with which the user wants to continue.
++ (instancetype)confirmationRequiredWithStringToConfirm:(nullable INSpeakableString *)stringToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntent.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,88 @@
+//
+//  INStartAudioCallIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+@class INPerson;
+@class INPersonResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+@interface INStartAudioCallIntent : INIntent
+
+- (instancetype)initWithContacts:(nullable NSArray<INPerson *> *)contacts NS_DESIGNATED_INITIALIZER;
+
+// Recipients of the audio call.
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INPerson *> *contacts;
+
+@end
+
+@class INStartAudioCallIntentResponse;
+
+/*!
+ @brief Protocol to declare support for handling an INStartAudioCallIntent 
+ @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+@protocol INStartAudioCallIntentHandling <NSObject>
+
+@required
+
+/*!
+ @brief handling method
+
+ @abstract Execute the task represented by the INStartAudioCallIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  startAudioCallIntent The input intent
+ @param  completion The response handling block takes a INStartAudioCallIntentResponse containing the details of the result of having executed the intent
+
+ @see  INStartAudioCallIntentResponse
+ */
+
+- (void)handleStartAudioCall:(INStartAudioCallIntent *)intent
+                  completion:(void (^)(INStartAudioCallIntentResponse *response))completion NS_SWIFT_NAME(handle(startAudioCall:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  startAudioCallIntent The input intent
+ @param  completion The response block contains an INStartAudioCallIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INStartAudioCallIntentResponse
+
+ */
+
+- (void)confirmStartAudioCall:(INStartAudioCallIntent *)intent
+                   completion:(void (^)(INStartAudioCallIntentResponse *response))completion NS_SWIFT_NAME(confirm(startAudioCall:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  startAudioCallIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveContactsForStartAudioCall:(INStartAudioCallIntent *)intent
+                          withCompletion:(void (^)(NSArray<INPersonResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolveContacts(forStartAudioCall:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntentResponse.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,35 @@
+//
+//  INStartAudioCallIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+typedef NS_ENUM(NSInteger, INStartAudioCallIntentResponseCode) {
+    INStartAudioCallIntentResponseCodeUnspecified = 0,
+    INStartAudioCallIntentResponseCodeReady,
+    INStartAudioCallIntentResponseCodeContinueInApp,
+    INStartAudioCallIntentResponseCodeFailure,
+    INStartAudioCallIntentResponseCodeFailureRequiringAppLaunch,
+    INStartAudioCallIntentResponseCodeFailureAppConfigurationRequired,
+    INStartAudioCallIntentResponseCodeFailureCallingServiceNotAvailable,
+} API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2));
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+@interface INStartAudioCallIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INStartAudioCallIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INStartAudioCallIntentResponseCode code;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartPhotoPlaybackIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartPhotoPlaybackIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartPhotoPlaybackIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartPhotoPlaybackIntent.h	2017-01-12 19:58:55.000000000 -0500
@@ -0,0 +1,137 @@
+//
+//  INStartPhotoPlaybackIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INConditionalOperator.h>
+#import <Intents/INPhotoAttributeOptions.h>
+
+@class INDateComponentsRange;
+@class INDateComponentsRangeResolutionResult;
+@class CLPlacemark;
+@class INPlacemarkResolutionResult;
+@class INStringResolutionResult;
+@class INPerson;
+@class INPersonResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INStartPhotoPlaybackIntent : INIntent
+
+- (instancetype)initWithDateCreated:(nullable INDateComponentsRange *)dateCreated
+                    locationCreated:(nullable CLPlacemark *)locationCreated
+                          albumName:(nullable NSString *)albumName
+                        searchTerms:(nullable NSArray<NSString *> *)searchTerms
+                 includedAttributes:(INPhotoAttributeOptions)includedAttributes
+                 excludedAttributes:(INPhotoAttributeOptions)excludedAttributes
+                      peopleInPhoto:(nullable NSArray<INPerson *> *)peopleInPhoto NS_DESIGNATED_INITIALIZER;
+
+// Include photos created in the specified date interval.
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INDateComponentsRange *dateCreated;
+
+// Include photos taken at the specified location.
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) CLPlacemark *locationCreated;
+
+// Include photos contained in albums matching this name.
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *albumName;
+
+// Include photos with keywords, names, descriptions, etc. that match these search terms.
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<NSString *> *searchTerms;
+
+// Describes how to combine the contents of the searchTerm array.";
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INConditionalOperator searchTermsOperator;
+
+// When specified, only match photos of the given types.
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INPhotoAttributeOptions includedAttributes;
+
+// When specified, do not match photos of the given types.
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INPhotoAttributeOptions excludedAttributes;
+
+// INPerson objects that should be present in the included photos, dependent on the peopleInPhotoOperator.
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INPerson *> *peopleInPhoto;
+
+// Describes how to combine the contents of the peopleInPhoto array.
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INConditionalOperator peopleInPhotoOperator;
+
+@end
+
+@class INStartPhotoPlaybackIntentResponse;
+
+/*!
+ @brief Protocol to declare support for handling an INStartPhotoPlaybackIntent 
+ @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@protocol INStartPhotoPlaybackIntentHandling <NSObject>
+
+@required
+
+/*!
+ @brief handling method
+
+ @abstract Execute the task represented by the INStartPhotoPlaybackIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  startPhotoPlaybackIntent The input intent
+ @param  completion The response handling block takes a INStartPhotoPlaybackIntentResponse containing the details of the result of having executed the intent
+
+ @see  INStartPhotoPlaybackIntentResponse
+ */
+
+- (void)handleStartPhotoPlayback:(INStartPhotoPlaybackIntent *)intent
+                      completion:(void (^)(INStartPhotoPlaybackIntentResponse *response))completion NS_SWIFT_NAME(handle(startPhotoPlayback:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  startPhotoPlaybackIntent The input intent
+ @param  completion The response block contains an INStartPhotoPlaybackIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INStartPhotoPlaybackIntentResponse
+
+ */
+
+- (void)confirmStartPhotoPlayback:(INStartPhotoPlaybackIntent *)intent
+                       completion:(void (^)(INStartPhotoPlaybackIntentResponse *response))completion NS_SWIFT_NAME(confirm(startPhotoPlayback:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  startPhotoPlaybackIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveDateCreatedForStartPhotoPlayback:(INStartPhotoPlaybackIntent *)intent
+                                 withCompletion:(void (^)(INDateComponentsRangeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveDateCreated(forStartPhotoPlayback:with:));
+
+- (void)resolveLocationCreatedForStartPhotoPlayback:(INStartPhotoPlaybackIntent *)intent
+                                     withCompletion:(void (^)(INPlacemarkResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveLocationCreated(forStartPhotoPlayback:with:));
+
+- (void)resolveAlbumNameForStartPhotoPlayback:(INStartPhotoPlaybackIntent *)intent
+                               withCompletion:(void (^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveAlbumName(forStartPhotoPlayback:with:));
+
+- (void)resolvePeopleInPhotoForStartPhotoPlayback:(INStartPhotoPlaybackIntent *)intent
+                                   withCompletion:(void (^)(NSArray<INPersonResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolvePeopleInPhoto(forStartPhotoPlayback:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartPhotoPlaybackIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartPhotoPlaybackIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartPhotoPlaybackIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartPhotoPlaybackIntentResponse.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,37 @@
+//
+//  INStartPhotoPlaybackIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+typedef NS_ENUM(NSInteger, INStartPhotoPlaybackIntentResponseCode) {
+    INStartPhotoPlaybackIntentResponseCodeUnspecified = 0,
+    INStartPhotoPlaybackIntentResponseCodeReady,
+    INStartPhotoPlaybackIntentResponseCodeContinueInApp,
+    INStartPhotoPlaybackIntentResponseCodeFailure,
+    INStartPhotoPlaybackIntentResponseCodeFailureRequiringAppLaunch,
+    INStartPhotoPlaybackIntentResponseCodeFailureAppConfigurationRequired,
+} API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INStartPhotoPlaybackIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INStartPhotoPlaybackIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INStartPhotoPlaybackIntentResponseCode code;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *searchResultsCount NS_REFINED_FOR_SWIFT;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartVideoCallIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartVideoCallIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartVideoCallIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartVideoCallIntent.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,90 @@
+//
+//  INStartVideoCallIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+@class INPerson;
+@class INPersonResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.12), ios(10.0))
+API_UNAVAILABLE(watchos)
+@interface INStartVideoCallIntent : INIntent
+
+- (instancetype)initWithContacts:(nullable NSArray<INPerson *> *)contacts NS_DESIGNATED_INITIALIZER;
+
+// Recipients of the video call.
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INPerson *> *contacts;
+
+@end
+
+@class INStartVideoCallIntentResponse;
+
+/*!
+ @brief Protocol to declare support for handling an INStartVideoCallIntent 
+ @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(macosx(10.12), ios(10.0))
+API_UNAVAILABLE(watchos)
+@protocol INStartVideoCallIntentHandling <NSObject>
+
+@required
+
+/*!
+ @brief handling method
+
+ @abstract Execute the task represented by the INStartVideoCallIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  startVideoCallIntent The input intent
+ @param  completion The response handling block takes a INStartVideoCallIntentResponse containing the details of the result of having executed the intent
+
+ @see  INStartVideoCallIntentResponse
+ */
+
+- (void)handleStartVideoCall:(INStartVideoCallIntent *)intent
+                  completion:(void (^)(INStartVideoCallIntentResponse *response))completion NS_SWIFT_NAME(handle(startVideoCall:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  startVideoCallIntent The input intent
+ @param  completion The response block contains an INStartVideoCallIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INStartVideoCallIntentResponse
+
+ */
+
+- (void)confirmStartVideoCall:(INStartVideoCallIntent *)intent
+                   completion:(void (^)(INStartVideoCallIntentResponse *response))completion NS_SWIFT_NAME(confirm(startVideoCall:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  startVideoCallIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveContactsForStartVideoCall:(INStartVideoCallIntent *)intent
+                          withCompletion:(void (^)(NSArray<INPersonResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolveContacts(forStartVideoCall:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartVideoCallIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartVideoCallIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartVideoCallIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartVideoCallIntentResponse.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,36 @@
+//
+//  INStartVideoCallIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+typedef NS_ENUM(NSInteger, INStartVideoCallIntentResponseCode) {
+    INStartVideoCallIntentResponseCodeUnspecified = 0,
+    INStartVideoCallIntentResponseCodeReady,
+    INStartVideoCallIntentResponseCodeContinueInApp,
+    INStartVideoCallIntentResponseCodeFailure,
+    INStartVideoCallIntentResponseCodeFailureRequiringAppLaunch,
+    INStartVideoCallIntentResponseCodeFailureAppConfigurationRequired,
+    INStartVideoCallIntentResponseCodeFailureCallingServiceNotAvailable,
+} API_AVAILABLE(macosx(10.12), ios(10.0)) API_UNAVAILABLE(watchos);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.12), ios(10.0))
+API_UNAVAILABLE(watchos)
+@interface INStartVideoCallIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INStartVideoCallIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INStartVideoCallIntentResponseCode code;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartWorkoutIntent.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartWorkoutIntent.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartWorkoutIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartWorkoutIntent.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,121 @@
+//
+//  INStartWorkoutIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INWorkoutGoalUnitType.h>
+#import <Intents/INWorkoutLocationType.h>
+
+@class INSpeakableString;
+@class INSpeakableStringResolutionResult;
+@class INDoubleResolutionResult;
+@class INWorkoutGoalUnitTypeResolutionResult;
+@class INWorkoutLocationTypeResolutionResult;
+@class INBooleanResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INStartWorkoutIntent : INIntent
+
+// Designated initializer. The `workoutName` can use `INWorkoutNameIdentifier` as its `identifier` parameter.
+- (instancetype)initWithWorkoutName:(nullable INSpeakableString *)workoutName
+                          goalValue:(nullable NSNumber *)goalValue
+                workoutGoalUnitType:(INWorkoutGoalUnitType)workoutGoalUnitType
+                workoutLocationType:(INWorkoutLocationType)workoutLocationType
+                        isOpenEnded:(nullable NSNumber *)isOpenEnded NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpeakableString *workoutName;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *goalValue NS_REFINED_FOR_SWIFT;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INWorkoutGoalUnitType workoutGoalUnitType;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INWorkoutLocationType workoutLocationType;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *isOpenEnded NS_REFINED_FOR_SWIFT;
+
+@end
+
+@class INStartWorkoutIntentResponse;
+
+/*!
+ @brief Protocol to declare support for handling an INStartWorkoutIntent 
+ @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@protocol INStartWorkoutIntentHandling <NSObject>
+
+@required
+
+/*!
+ @brief handling method
+
+ @abstract Execute the task represented by the INStartWorkoutIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  startWorkoutIntent The input intent
+ @param  completion The response handling block takes a INStartWorkoutIntentResponse containing the details of the result of having executed the intent
+
+ @see  INStartWorkoutIntentResponse
+ */
+
+- (void)handleStartWorkout:(INStartWorkoutIntent *)intent
+                completion:(void (^)(INStartWorkoutIntentResponse *response))completion NS_SWIFT_NAME(handle(startWorkout:completion:));
+
+@optional
+
+/*!
+ @brief Confirmation method
+ @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  startWorkoutIntent The input intent
+ @param  completion The response block contains an INStartWorkoutIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INStartWorkoutIntentResponse
+
+ */
+
+- (void)confirmStartWorkout:(INStartWorkoutIntent *)intent
+                 completion:(void (^)(INStartWorkoutIntentResponse *response))completion NS_SWIFT_NAME(confirm(startWorkout:completion:));
+
+/*!
+ @brief Resolution methods
+ @abstract Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  startWorkoutIntent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveWorkoutNameForStartWorkout:(INStartWorkoutIntent *)intent
+                           withCompletion:(void (^)(INSpeakableStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveWorkoutName(forStartWorkout:with:));
+
+- (void)resolveGoalValueForStartWorkout:(INStartWorkoutIntent *)intent
+                         withCompletion:(void (^)(INDoubleResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveGoalValue(forStartWorkout:with:));
+
+- (void)resolveWorkoutGoalUnitTypeForStartWorkout:(INStartWorkoutIntent *)intent
+                                   withCompletion:(void (^)(INWorkoutGoalUnitTypeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveWorkoutGoalUnitType(forStartWorkout:with:));
+
+- (void)resolveWorkoutLocationTypeForStartWorkout:(INStartWorkoutIntent *)intent
+                                   withCompletion:(void (^)(INWorkoutLocationTypeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveWorkoutLocationType(forStartWorkout:with:));
+
+- (void)resolveIsOpenEndedForStartWorkout:(INStartWorkoutIntent *)intent
+                           withCompletion:(void (^)(INBooleanResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveIsOpenEnded(forStartWorkout:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartWorkoutIntentResponse.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartWorkoutIntentResponse.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartWorkoutIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartWorkoutIntentResponse.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,36 @@
+//
+//  INStartWorkoutIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+typedef NS_ENUM(NSInteger, INStartWorkoutIntentResponseCode) {
+    INStartWorkoutIntentResponseCodeUnspecified = 0,
+    INStartWorkoutIntentResponseCodeReady,
+    INStartWorkoutIntentResponseCodeContinueInApp,
+    INStartWorkoutIntentResponseCodeFailure,
+    INStartWorkoutIntentResponseCodeFailureRequiringAppLaunch,
+    INStartWorkoutIntentResponseCodeFailureOngoingWorkout,
+    INStartWorkoutIntentResponseCodeFailureNoMatchingWorkout,
+} API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INStartWorkoutIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INStartWorkoutIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INStartWorkoutIntentResponseCode code;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStringResolutionResult.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStringResolutionResult.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStringResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStringResolutionResult.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,27 @@
+//
+//  INStringResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+@interface INStringResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given string. The resolvedString can be different than the original string. This allows app extensions to apply business logic constraints to the string.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedString:(NSString *)resolvedString NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to disambiguate between the provided strings.
++ (instancetype)disambiguationWithStringsToDisambiguate:(NSArray<NSString *> *)stringsToDisambiguate NS_SWIFT_NAME(disambiguation(with:));
+
+// This resolution result is to ask Siri to confirm if this is the string with which the user wants to continue.
++ (instancetype)confirmationRequiredWithStringToConfirm:(nullable NSString *)stringToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTemperatureResolutionResult.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTemperatureResolutionResult.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTemperatureResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTemperatureResolutionResult.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,29 @@
+//
+//  INTemperatureResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+@class INTemperature;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
+@interface INTemperatureResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given temperature. The resolvedTemperature can be different than the original temperature. This allows app extensions to apply business logic constraints to the temperature. For example, constraining it to a maximum or minimum value.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedTemperature:(NSMeasurement<NSUnitTemperature *> *)resolvedTemperature NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to disambiguate between the provided temperatures.
++ (instancetype)disambiguationWithTemperaturesToDisambiguate:(NSArray<NSMeasurement<NSUnitTemperature *> *> *)temperaturesToDisambiguate NS_SWIFT_NAME(disambiguation(with:));
+
+// This resolution result is to ask Siri to confirm if this is the temperature with which the user wants to continue.
++ (instancetype)confirmationRequiredWithTemperatureToConfirm:(nullable NSMeasurement<NSUnitTemperature *> *)temperatureToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTermsAndConditions.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTermsAndConditions.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTermsAndConditions.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTermsAndConditions.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,24 @@
+//
+//  INTermsAndConditions.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+// This API requires you to work with Apple Maps before your application can use it. For information on how to get started, please go to MapsConnect.
+//
+// http://mapsconnect.apple.com/info/extensions
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(macosx)
+@interface INTermsAndConditions : NSObject <NSSecureCoding, NSCopying>
+
+- (instancetype)initWithLocalizedTermsAndConditionsText:(NSString *)localizedTermsAndConditionsText privacyPolicyURL:(nullable NSURL*)privacyPolicyURL termsAndConditionsURL:(nullable NSURL *)termsAndConditionsURL NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) NSString *localizedTermsAndConditionsText; // A string that contains a summary of the vendor's terms and conditions.
+@property (readonly, nullable, NS_NONATOMIC_IOSONLY) NSURL *privacyPolicyURL; // An optional URL that links to the vendor's privacy policy.
+@property (readonly, nullable, NS_NONATOMIC_IOSONLY) NSURL *termsAndConditionsURL; // An optional URL that links to the vendor's full terms and conditions.
+
+@end
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVocabulary.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVocabulary.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVocabulary.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVocabulary.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,59 @@
+//
+//  INVocabulary.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_ENUM(NSInteger, INVocabularyStringType) {
+    /// The name of a contact as a person will say it, for example “Jon Smith”, “Apple”.
+    INVocabularyStringTypeContactName = 1,
+
+    /// The name of a group of contacts as a person will say it, for example "Tahoe Trip".
+    INVocabularyStringTypeContactGroupName,
+
+    /// A keyword associated with an image or images, for example "food", "Vacation".
+    INVocabularyStringTypePhotoTag = 100,
+
+    /// The name for a photograph album, for example "WWDC 2015 Karaoke".
+    /// You may find that INVocabularyStringTypePhotoTag is a better match for concepts that are similar to, but not exactly, albums.
+    INVocabularyStringTypePhotoAlbumName,
+
+    /// The name a user has created for a workout, for example  “Half Marathon”, “Kettlebell exercise”
+    INVocabularyStringTypeWorkoutActivityName = 200,
+
+    /// The name of a vehicle configuration profile, for example "Roadtrip", "Rally", "Good Weather".
+    /// For use by automaker apps that are enabled to work with CarPlay <https://developer.apple.com/carplay/>.
+    INVocabularyStringTypeCarProfileName = 300,
+    
+    /// The name of a vehicle as a person will say it, for example “BMW”, “My Convertible”.
+    INVocabularyStringTypeCarName NS_ENUM_AVAILABLE(10_12_3, 10_3),
+    
+    /// The name of an organization to pay as a person will say it, for example “PG&E”, “Comcast”.
+    INVocabularyStringTypePaymentsOrganizationName NS_ENUM_AVAILABLE(10_12_3, 10_3) = 400,
+    
+    /// The name of an account nick name as a person will say it, for example “Checking”, “Rainy day savings”.
+    INVocabularyStringTypePaymentsAccountNickname NS_ENUM_AVAILABLE(10_12_3, 10_3),
+};
+
+API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx, watchos, tvos)
+@interface INVocabulary : NSObject
+
++ (instancetype)sharedVocabulary;
+
+/// Replaces all vocabulary strings already set for the given type.
+/// Strings should be sorted by their expected importance to the user, in descending order.
+/// There is no guarantee that every provided string will be used, but preference is given to strings at the beginning of the set.
+/// Any strings larger than 1024 bytes when encoded as UTF-16 (roughly 500 characters) will be discarded.
+- (void)setVocabularyStrings:(NSOrderedSet<NSString *> *)vocabulary ofType:(INVocabularyStringType)type NS_EXTENSION_UNAVAILABLE("INVocabulary is not available to extensions. The main app is responsible for providing all vocabulary.");
+
+/// Removes all vocabulary strings for every INVocabularyStringType the calling app has previously registered.
+- (void)removeAllVocabularyStrings NS_EXTENSION_UNAVAILABLE("INVocabulary is not available to extensions. The main app is responsible for providing all vocabulary.");
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INWorkoutGoalUnitType.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INWorkoutGoalUnitType.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INWorkoutGoalUnitType.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INWorkoutGoalUnitType.h	2017-01-12 20:09:30.000000000 -0500
@@ -0,0 +1,28 @@
+//
+//  INWorkoutGoalUnitType.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INWorkoutGoalUnitType_h
+#define INWorkoutGoalUnitType_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_ENUM(NSInteger, INWorkoutGoalUnitType) {
+    INWorkoutGoalUnitTypeUnknown = 0,
+    INWorkoutGoalUnitTypeInch,
+    INWorkoutGoalUnitTypeMeter,
+    INWorkoutGoalUnitTypeFoot,
+    INWorkoutGoalUnitTypeMile,
+    INWorkoutGoalUnitTypeYard,
+    INWorkoutGoalUnitTypeSecond,
+    INWorkoutGoalUnitTypeMinute,
+    INWorkoutGoalUnitTypeHour,
+    INWorkoutGoalUnitTypeJoule,
+    INWorkoutGoalUnitTypeKiloCalorie,
+} API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+#endif // INWorkoutGoalUnitType_h
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INWorkoutGoalUnitTypeResolutionResult.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INWorkoutGoalUnitTypeResolutionResult.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INWorkoutGoalUnitTypeResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INWorkoutGoalUnitTypeResolutionResult.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,27 @@
+//
+//  INWorkoutGoalUnitTypeResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INWorkoutGoalUnitType.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INWorkoutGoalUnitTypeResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given INWorkoutGoalUnitType. The resolvedValue can be different than the original INWorkoutGoalUnitType. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedValue:(INWorkoutGoalUnitType)resolvedValue NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
++ (instancetype)confirmationRequiredWithValueToConfirm:(INWorkoutGoalUnitType)valueToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INWorkoutLocationType.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INWorkoutLocationType.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INWorkoutLocationType.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INWorkoutLocationType.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,20 @@
+//
+//  INWorkoutLocationType.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INWorkoutLocationType_h
+#define INWorkoutLocationType_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_ENUM(NSInteger, INWorkoutLocationType) {
+    INWorkoutLocationTypeUnknown = 0,
+    INWorkoutLocationTypeOutdoor,
+    INWorkoutLocationTypeIndoor,
+} API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
+
+#endif // INWorkoutLocationType_h
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INWorkoutLocationTypeResolutionResult.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INWorkoutLocationTypeResolutionResult.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INWorkoutLocationTypeResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INWorkoutLocationTypeResolutionResult.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,27 @@
+//
+//  INWorkoutLocationTypeResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INWorkoutLocationType.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
+@interface INWorkoutLocationTypeResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given INWorkoutLocationType. The resolvedValue can be different than the original INWorkoutLocationType. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedValue:(INWorkoutLocationType)resolvedValue NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
++ (instancetype)confirmationRequiredWithValueToConfirm:(INWorkoutLocationType)valueToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INWorkoutNameIdentifier.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INWorkoutNameIdentifier.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INWorkoutNameIdentifier.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INWorkoutNameIdentifier.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,30 @@
+//
+//  INWorkoutNameIdentifier.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NSString *INWorkoutNameIdentifier NS_STRING_ENUM;
+
+INTENTS_EXTERN INWorkoutNameIdentifier const INWorkoutNameIdentifierRun NS_SWIFT_NAME(INWorkoutNameIdentifier.run) API_AVAILABLE(ios(10.2), watchos(3.2)) API_UNAVAILABLE(macosx);
+INTENTS_EXTERN INWorkoutNameIdentifier const INWorkoutNameIdentifierSit NS_SWIFT_NAME(INWorkoutNameIdentifier.sit) API_AVAILABLE(ios(10.2), watchos(3.2)) API_UNAVAILABLE(macosx);
+INTENTS_EXTERN INWorkoutNameIdentifier const INWorkoutNameIdentifierSteps NS_SWIFT_NAME(INWorkoutNameIdentifier.steps) API_AVAILABLE(ios(10.2), watchos(3.2)) API_UNAVAILABLE(macosx);
+INTENTS_EXTERN INWorkoutNameIdentifier const INWorkoutNameIdentifierStand NS_SWIFT_NAME(INWorkoutNameIdentifier.stand) API_AVAILABLE(ios(10.2), watchos(3.2)) API_UNAVAILABLE(macosx);
+INTENTS_EXTERN INWorkoutNameIdentifier const INWorkoutNameIdentifierMove NS_SWIFT_NAME(INWorkoutNameIdentifier.move) API_AVAILABLE(ios(10.2), watchos(3.2)) API_UNAVAILABLE(macosx);
+INTENTS_EXTERN INWorkoutNameIdentifier const INWorkoutNameIdentifierWalk NS_SWIFT_NAME(INWorkoutNameIdentifier.walk) API_AVAILABLE(ios(10.2), watchos(3.2)) API_UNAVAILABLE(macosx);
+INTENTS_EXTERN INWorkoutNameIdentifier const INWorkoutNameIdentifierYoga NS_SWIFT_NAME(INWorkoutNameIdentifier.yoga) API_AVAILABLE(ios(10.2), watchos(3.2)) API_UNAVAILABLE(macosx);
+INTENTS_EXTERN INWorkoutNameIdentifier const INWorkoutNameIdentifierDance NS_SWIFT_NAME(INWorkoutNameIdentifier.dance) API_AVAILABLE(ios(10.2), watchos(3.2)) API_UNAVAILABLE(macosx);
+INTENTS_EXTERN INWorkoutNameIdentifier const INWorkoutNameIdentifierCrosstraining NS_SWIFT_NAME(INWorkoutNameIdentifier.crosstraining) API_AVAILABLE(ios(10.2), watchos(3.2)) API_UNAVAILABLE(macosx);
+INTENTS_EXTERN INWorkoutNameIdentifier const INWorkoutNameIdentifierElliptical NS_SWIFT_NAME(INWorkoutNameIdentifier.elliptical) API_AVAILABLE(ios(10.2), watchos(3.2)) API_UNAVAILABLE(macosx);
+INTENTS_EXTERN INWorkoutNameIdentifier const INWorkoutNameIdentifierRower NS_SWIFT_NAME(INWorkoutNameIdentifier.rower) API_AVAILABLE(ios(10.2), watchos(3.2)) API_UNAVAILABLE(macosx);
+INTENTS_EXTERN INWorkoutNameIdentifier const INWorkoutNameIdentifierCycle NS_SWIFT_NAME(INWorkoutNameIdentifier.cycle) API_AVAILABLE(ios(10.2), watchos(3.2)) API_UNAVAILABLE(macosx);
+INTENTS_EXTERN INWorkoutNameIdentifier const INWorkoutNameIdentifierStairs NS_SWIFT_NAME(INWorkoutNameIdentifier.stairs) API_AVAILABLE(ios(10.2), watchos(3.2)) API_UNAVAILABLE(macosx);
+INTENTS_EXTERN INWorkoutNameIdentifier const INWorkoutNameIdentifierOther NS_SWIFT_NAME(INWorkoutNameIdentifier.other) API_AVAILABLE(ios(10.2), watchos(3.2)) API_UNAVAILABLE(macosx);
+INTENTS_EXTERN INWorkoutNameIdentifier const INWorkoutNameIdentifierIndoorrun NS_SWIFT_NAME(INWorkoutNameIdentifier.indoorrun) API_AVAILABLE(ios(10.2), watchos(3.2)) API_UNAVAILABLE(macosx);
+INTENTS_EXTERN INWorkoutNameIdentifier const INWorkoutNameIdentifierIndoorcycle NS_SWIFT_NAME(INWorkoutNameIdentifier.indoorcycle) API_AVAILABLE(ios(10.2), watchos(3.2)) API_UNAVAILABLE(macosx);
+INTENTS_EXTERN INWorkoutNameIdentifier const INWorkoutNameIdentifierIndoorwalk NS_SWIFT_NAME(INWorkoutNameIdentifier.indoorwalk) API_AVAILABLE(ios(10.2), watchos(3.2)) API_UNAVAILABLE(macosx);
+INTENTS_EXTERN INWorkoutNameIdentifier const INWorkoutNameIdentifierExercise NS_SWIFT_NAME(INWorkoutNameIdentifier.exercise) API_AVAILABLE(ios(10.2), watchos(3.2)) API_UNAVAILABLE(macosx);
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,199 @@
+//
+//  Intents.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+//! Project version number for Intents.
+FOUNDATION_EXPORT double IntentsVersionNumber;
+
+//! Project version string for Intents.
+FOUNDATION_EXPORT const unsigned char IntentsVersionString[];
+
+#ifndef __INTENTS_INDIRECT__
+#define __INTENTS_INDIRECT__
+#endif
+
+// Base
+#import <Intents/INIntent.h>
+#import <Intents/INIntentErrors.h>
+#import <Intents/INIntentHandlerProviding.h>
+#import <Intents/INIntentIdentifiers.h>
+#import <Intents/INIntentResponse.h>
+#import <Intents/INIntentResolutionResult.h>
+#import <Intents/INDomainHandling.h>
+#import <Intents/INInteraction.h>
+#import <Intents/INSpeakable.h>
+
+// Intents & Intent Responses
+#import <Intents/INIntents.h>
+#import <Intents/INIntentResponses.h>
+
+// Extension
+#import <Intents/INExtension.h>
+
+// Common Types
+#import <Intents/INPersonHandle.h>
+#import <Intents/INCurrencyAmount.h>
+#import <Intents/INDateComponentsRange.h>
+#import <Intents/INImage.h>
+#import <Intents/INPaymentMethod.h>
+#import <Intents/INPaymentMethodType.h>
+#import <Intents/INPerson.h>
+#import <Intents/INSpeakableString.h>
+#import <Intents/INPersonHandleLabel.h>
+#import <Intents/INPersonRelationship.h>
+
+// Common Resolution Results
+#import <Intents/INBooleanResolutionResult.h>
+#import <Intents/INCurrencyAmountResolutionResult.h>
+#import <Intents/INDateComponentsRangeResolutionResult.h>
+#import <Intents/INDoubleResolutionResult.h>
+#import <Intents/INIntegerResolutionResult.h>
+#import <Intents/INPersonResolutionResult.h>
+#import <Intents/INPlacemarkResolutionResult.h>
+#import <Intents/INSpeakableStringResolutionResult.h>
+#import <Intents/INStringResolutionResult.h>
+#import <Intents/INTemperatureResolutionResult.h>
+#import <Intents/INDateComponentsResolutionResult.h>
+#import <Intents/INRestaurantResolutionResult.h>
+#import <Intents/INRestaurantGuestResolutionResult.h>
+
+// Calls Domain
+#import <Intents/INSearchCallHistoryIntent.h>
+#import <Intents/INSearchCallHistoryIntentResponse.h>
+#import <Intents/INStartAudioCallIntent.h>
+#import <Intents/INStartAudioCallIntentResponse.h>
+#import <Intents/INStartVideoCallIntent.h>
+#import <Intents/INStartVideoCallIntentResponse.h>
+
+#import <Intents/INCallRecordType.h>
+#import <Intents/INCallRecordTypeResolutionResult.h>
+#import <Intents/INCallCapabilityOptions.h>
+
+// CarPlay & Radio Domains
+#import <Intents/INSetAudioSourceInCarIntent.h>
+#import <Intents/INSetAudioSourceInCarIntentResponse.h>
+#import <Intents/INSetClimateSettingsInCarIntent.h>
+#import <Intents/INSetClimateSettingsInCarIntentResponse.h>
+#import <Intents/INSetDefrosterSettingsInCarIntent.h>
+#import <Intents/INSetDefrosterSettingsInCarIntentResponse.h>
+#import <Intents/INSetSeatSettingsInCarIntent.h>
+#import <Intents/INSetSeatSettingsInCarIntentResponse.h>
+#import <Intents/INSetProfileInCarIntent.h>
+#import <Intents/INSetProfileInCarIntentResponse.h>
+#import <Intents/INSaveProfileInCarIntent.h>
+#import <Intents/INSaveProfileInCarIntentResponse.h>
+#import <Intents/INSetRadioStationIntent.h>
+#import <Intents/INSetRadioStationIntentResponse.h>
+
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
+#import <Intents/INRadioType.h>
+#import <Intents/INRadioTypeResolutionResult.h>
+#import <Intents/INRelativeReference.h>
+#import <Intents/INRelativeReferenceResolutionResult.h>
+#import <Intents/INRelativeSetting.h>
+#import <Intents/INRelativeSettingResolutionResult.h>
+
+// Messages Domain
+#import <Intents/INSearchForMessagesIntent.h>
+#import <Intents/INSearchForMessagesIntentResponse.h>
+#import <Intents/INSendMessageIntent.h>
+#import <Intents/INSendMessageIntentResponse.h>
+#import <Intents/INSetMessageAttributeIntent.h>
+#import <Intents/INSetMessageAttributeIntentResponse.h>
+
+#import <Intents/INMessage.h>
+#import <Intents/INMessageAttribute.h>
+#import <Intents/INMessageAttributeResolutionResult.h>
+#import <Intents/INMessageAttributeOptions.h>
+#import <Intents/INMessageAttributeOptionsResolutionResult.h>
+
+// Payments Domain
+#import <Intents/INBillDetails.h>
+#import <Intents/INBillPayee.h>
+#import <Intents/INBillPayeeResolutionResult.h>
+#import <Intents/INBillType.h>
+#import <Intents/INPaymentRecord.h>
+#import <Intents/INPaymentStatus.h>
+#import <Intents/INPaymentAccount.h>
+#import <Intents/INPaymentAccountResolutionResult.h>
+#import <Intents/INPaymentAmount.h>
+#import <Intents/INPaymentAmountResolutionResult.h>
+#import <Intents/INBillTypeResolutionResult.h>
+#import <Intents/INPaymentStatusResolutionResult.h>
+
+// Photos Domain
+#import <Intents/INSearchForPhotosIntent.h>
+#import <Intents/INSearchForPhotosIntentResponse.h>
+#import <Intents/INStartPhotoPlaybackIntent.h>
+#import <Intents/INStartPhotoPlaybackIntentResponse.h>
+
+#import <Intents/INPhotoAttributeOptions.h>
+
+// Ridesharing Domain
+#import <Intents/INListRideOptionsIntent.h>
+#import <Intents/INListRideOptionsIntentResponse.h>
+#import <Intents/INRequestRideIntent.h>
+#import <Intents/INRequestRideIntentResponse.h>
+#import <Intents/INGetRideStatusIntent.h>
+#import <Intents/INGetRideStatusIntentResponse.h>
+
+#import <Intents/INPriceRange.h>
+#import <Intents/INRideOption.h>
+#import <Intents/INRideStatus.h>
+#import <Intents/INRidePhase.h>
+#import <Intents/INRideDriver.h>
+#import <Intents/INRideVehicle.h>
+#import <Intents/INRideFareLineItem.h>
+#import <Intents/INRidePartySizeOption.h>
+#import <Intents/INRideCompletionStatus.h>
+
+// Workouts Domain
+#import <Intents/INStartWorkoutIntent.h>
+#import <Intents/INStartWorkoutIntentResponse.h>
+#import <Intents/INPauseWorkoutIntent.h>
+#import <Intents/INPauseWorkoutIntentResponse.h>
+#import <Intents/INEndWorkoutIntent.h>
+#import <Intents/INEndWorkoutIntentResponse.h>
+#import <Intents/INCancelWorkoutIntent.h>
+#import <Intents/INCancelWorkoutIntentResponse.h>
+#import <Intents/INResumeWorkoutIntent.h>
+#import <Intents/INResumeWorkoutIntentResponse.h>
+
+#import <Intents/INWorkoutGoalUnitType.h>
+#import <Intents/INWorkoutGoalUnitTypeResolutionResult.h>
+#import <Intents/INWorkoutLocationType.h>
+#import <Intents/INWorkoutLocationTypeResolutionResult.h>
+#import <Intents/INWorkoutNameIdentifier.h>
+
+// Restaurant Booking
+#import <Intents/INIntentRestaurantReservation.h>
+
+// User Vocabulary
+#import <Intents/INVocabulary.h>
+
+// Utilities
+#import <Intents/INSiriAuthorizationStatus.h>
+#import <Intents/INPreferences.h>
+#import <Intents/CLPlacemark+IntentsAdditions.h>
+#import <Intents/NSUserActivity+IntentsAdditions.h>
+#import <Intents/INPerson+SiriAdditions.h>
+
+// Deprecated
+#import <Intents/INRideDriver_Deprecated.h>
+#import <Intents/INSaveProfileInCarIntent_Deprecated.h>
+#import <Intents/INSetProfileInCarIntent_Deprecated.h>
+#import <Intents/INRequestRideIntent_Deprecated.h>
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/IntentsDefines.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/IntentsDefines.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/IntentsDefines.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/IntentsDefines.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,14 @@
+//
+//  IntentsDefines.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Availability.h>
+
+#ifdef __cplusplus
+#define INTENTS_EXTERN extern "C" __attribute__((visibility ("default")))
+#else
+#define INTENTS_EXTERN extern __attribute__((visibility ("default")))
+#endif
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/NSUserActivity+IntentsAdditions.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/NSUserActivity+IntentsAdditions.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/NSUserActivity+IntentsAdditions.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/NSUserActivity+IntentsAdditions.h	2017-01-12 20:09:31.000000000 -0500
@@ -0,0 +1,20 @@
+//
+//  NSUserActivity+IntentsAdditions.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+@class INInteraction;
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface NSUserActivity (IntentsAdditions)
+
+@property (readonly, nullable, NS_NONATOMIC_IOSONLY) INInteraction *interaction API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2));
+
+@end
+
+NS_ASSUME_NONNULL_END

```