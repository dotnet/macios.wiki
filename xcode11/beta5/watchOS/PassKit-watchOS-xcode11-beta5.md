#PassKit.framework
https://github.com/xamarin/xamarin-macios/pull/6719

``` diff
diff -ruN /tmp/24068-27779/PassKit.framework/Headers/PKAddPaymentPassRequest.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPaymentPassRequest.h
--- /tmp/24068-27779/PassKit.framework/Headers/PKAddPaymentPassRequest.h	2019-07-29 14:48:08.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPaymentPassRequest.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,77 +0,0 @@
-//
-//  PKAddPaymentPassRequest.h
-//  PassKit
-//
-//  Copyright © 2018 Apple, Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-#import <PassKit/PKConstants.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-@class PKLabeledValue;
-
-typedef NS_ENUM(NSInteger, PKAddPaymentPassStyle) {
-    PKAddPaymentPassStylePayment,
-    PKAddPaymentPassStyleAccess
-} API_AVAILABLE(ios(12.0), watchos(5.0));
-
-API_AVAILABLE(ios(9.0), watchos(2.0))
-@interface PKAddPaymentPassRequestConfiguration : NSObject
-
-/* Schemes defined in PKConstants.h.
- * Supported Schemes:
- *  PKEncryptionSchemeECC_V2:
- *      ephemeralPublicKey
- *  PKEncryptionSchemeRSA_V2:
- *      wrappedKey
- */
-- (nullable instancetype)initWithEncryptionScheme:(PKEncryptionScheme)encryptionScheme NS_DESIGNATED_INITIALIZER;
-
-@property (nonatomic, copy, readonly) PKEncryptionScheme encryptionScheme;
-
-/* Display Properties:
- *  At least one of cardholder name or primary account suffix must be supplied.
- */
-@property (nonatomic, assign) PKAddPaymentPassStyle style API_AVAILABLE(ios(12.0), watchos(5.0));
-@property (nonatomic, copy, nullable) NSString *cardholderName;
-@property (nonatomic, copy, nullable) NSString *primaryAccountSuffix;
-
-@property (nonatomic, copy) NSArray<PKLabeledValue *> *cardDetails API_AVAILABLE(ios(10.1), watchos(3.1));
-
-@property (nonatomic, copy, nullable) NSString *localizedDescription;
-
-/* Pass Library Filters:
- *  If the filtered set is empty, then all filter will be ignored.
- */
-@property (nonatomic, copy, nullable) NSString *primaryAccountIdentifier;
-
-/* Filters introduction page to a specific network - does not function as a restriction.
- */
-@property (nonatomic, copy, nullable) PKPaymentNetwork paymentNetwork;
-
-/* Filters introduction page to a specific set of images - does not function as a restriction.
- */
-@property (nonatomic, copy) NSSet<NSString *> *productIdentifiers API_AVAILABLE(ios(12.3), watchos(5.3));
-
-@property (nonatomic, assign) BOOL requiresFelicaSecureElement API_AVAILABLE(ios(10.1), watchos(3.1));
-
-@end
-
-API_AVAILABLE(ios(9.0), watchos(2.0))
-@interface PKAddPaymentPassRequest : NSObject
-
-- (instancetype)init NS_DESIGNATED_INITIALIZER;
-
-@property (nonatomic, copy, nullable) NSData *encryptedPassData;
-@property (nonatomic, copy, nullable) NSData *activationData;
-
-/* Scheme dependent properties:
- */
-@property (nonatomic, copy, nullable) NSData *ephemeralPublicKey;
-@property (nonatomic, copy, nullable) NSData *wrappedKey;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /tmp/24068-27779/PassKit.framework/Headers/PKPayment.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPayment.h
--- /tmp/24068-27779/PassKit.framework/Headers/PKPayment.h	2019-07-29 14:48:08.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPayment.h	2019-07-25 17:40:16.000000000 -0400
@@ -4,9 +4,9 @@
 //  Copyright (c) 2014 Apple, Inc. All rights reserved.
 //
 
-#if TARGET_OS_IOS && !TARGET_OS_UIKITFORMAC
+#if TARGET_OS_IOS && !TARGET_OS_MACCATALYST
 #import <AddressBook/ABRecord.h>
-#endif // TARGET_OS_IOS && !TARGET_OS_UIKITFORMAC
+#endif // TARGET_OS_IOS && !TARGET_OS_MACCATALYST
 #import <PassKit/PKPaymentToken.h>
 
 @class PKShippingMethod;
@@ -28,9 +28,9 @@
 // the requiredBillingAddressFields property of the PKPaymentRequest.
 @property (nonatomic, strong, readonly, nullable) PKContact *billingContact API_AVAILABLE(ios(9.0), watchos(3.0));
 
-#if TARGET_OS_IOS && !TARGET_OS_UIKITFORMAC
+#if TARGET_OS_IOS && !TARGET_OS_MACCATALYST
 @property (nonatomic, assign, readonly, nullable) ABRecordRef billingAddress API_DEPRECATED("Use billingContact instead", ios(8.0, 9.0)) __WATCHOS_PROHIBITED;
-#endif // TARGET_OS_IOS && !TARGET_OS_UIKITFORMAC
+#endif // TARGET_OS_IOS && !TARGET_OS_MACCATALYST
 
 // The full shipping address that the user selected for this transaction.  Fields are
 // constrained to those specified in the requiredShippingAddressFields property of the original
@@ -38,9 +38,9 @@
 // the requiredShippingAddressFields property of the PKPaymentRequest.
 @property (nonatomic, strong, readonly, nullable) PKContact *shippingContact API_AVAILABLE(ios(9.0), watchos(3.0));
 
-#if TARGET_OS_IOS && !TARGET_OS_UIKITFORMAC
+#if TARGET_OS_IOS && !TARGET_OS_MACCATALYST
 @property (nonatomic, assign, readonly, nullable) ABRecordRef shippingAddress API_DEPRECATED("Use shippingContact instead", ios(8.0, 9.0)) __WATCHOS_PROHIBITED;
-#endif // TARGET_OS_IOS && !TARGET_OS_UIKITFORMAC
+#endif // TARGET_OS_IOS && !TARGET_OS_MACCATALYST
 
 // The shipping method that the user chose.  This property is only set when the
 // application has set the shippingMethods property of the PKPaymentRequest.
diff -ruN /tmp/24068-27779/PassKit.framework/Headers/PKPaymentMethod.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentMethod.h
--- /tmp/24068-27779/PassKit.framework/Headers/PKPaymentMethod.h	2019-07-29 14:48:08.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentMethod.h	2019-07-25 17:39:09.000000000 -0400
@@ -10,6 +10,7 @@
 #import <Foundation/Foundation.h>
 #import <PassKit/PKConstants.h>
 
+@class CNContact;
 @class PKPaymentPass;
 
 NS_ASSUME_NONNULL_BEGIN
@@ -38,6 +39,9 @@
 // The payment pass - will only be provided if your app is entitled to view the pass in question
 @property (nonatomic, copy, readonly, nullable) PKPaymentPass *paymentPass;
 
+// A partially redacted billing address. Only available if no shipping address info was requested.
+@property (nonatomic, copy, readonly, nullable) CNContact *billingAddress API_AVAILABLE(ios(13.0), watchos(6.0));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/24068-27779/PassKit.framework/Headers/PKPaymentRequest.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentRequest.h
--- /tmp/24068-27779/PassKit.framework/Headers/PKPaymentRequest.h	2019-07-29 14:48:08.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentRequest.h	2019-07-25 17:47:33.000000000 -0400
@@ -7,7 +7,7 @@
 #import <Foundation/Foundation.h>
 #import <PassKit/PKConstants.h>
 
-#if TARGET_OS_IOS && !TARGET_OS_UIKITFORMAC
+#if TARGET_OS_IOS && !TARGET_OS_MACCATALYST
 #import <AddressBook/ABRecord.h>
 #endif // TARGET_OS_IOS
 
@@ -166,7 +166,7 @@
 // issued in the supported countries.
 @property (nonatomic, copy, nullable) NSSet<NSString *> *supportedCountries API_AVAILABLE(ios(11.0), watchos(4.0));
 
-#if TARGET_OS_IOS && !TARGET_OS_UIKITFORMAC
+#if TARGET_OS_IOS && !TARGET_OS_MACCATALYST
 // These properties have been deprecated and should not be used.
 @property (nonatomic, assign, nullable) ABRecordRef shippingAddress __WATCHOS_PROHIBITED API_DEPRECATED("ABRecordRef has been deprecated, and does not support all available address properties. You should migrate to shippingContact.", ios(8.0, 9.0));
 
diff -ruN /tmp/24068-27779/PassKit.framework/Headers/PKPaymentRequestStatus.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentRequestStatus.h
--- /tmp/24068-27779/PassKit.framework/Headers/PKPaymentRequestStatus.h	2019-07-29 14:48:08.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentRequestStatus.h	2019-07-25 17:39:09.000000000 -0400
@@ -65,6 +65,12 @@
 API_AVAILABLE(ios(11.0), watchos(4.0))
 @interface PKPaymentRequestPaymentMethodUpdate : PKPaymentRequestUpdate
 
+// You may optionally supply errors here.
+// See PKError for specific NSError keys to use.
+- (instancetype)initWithErrors:(nullable NSArray<NSError *> *)errors
+           paymentSummaryItems:(NSArray<PKPaymentSummaryItem *> *)paymentSummaryItems NS_DESIGNATED_INITIALIZER;
+
+@property (null_resettable, nonatomic, copy) NSArray<NSError *> *errors;
 @end
 
 NS_ASSUME_NONNULL_END

```