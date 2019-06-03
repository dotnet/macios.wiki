#PassKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPaymentPassRequest.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPaymentPassRequest.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPaymentPassRequest.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPaymentPassRequest.h	2019-06-01 16:41:47.000000000 -0400
@@ -0,0 +1,77 @@
+//
+//  PKAddPaymentPassRequest.h
+//  PassKit
+//
+//  Copyright © 2018 Apple, Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <PassKit/PKConstants.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class PKLabeledValue;
+
+typedef NS_ENUM(NSInteger, PKAddPaymentPassStyle) {
+    PKAddPaymentPassStylePayment,
+    PKAddPaymentPassStyleAccess
+} API_AVAILABLE(ios(12.0), watchos(5.0));
+
+API_AVAILABLE(ios(9.0), watchos(2.0))
+@interface PKAddPaymentPassRequestConfiguration : NSObject
+
+/* Schemes defined in PKConstants.h.
+ * Supported Schemes:
+ *  PKEncryptionSchemeECC_V2:
+ *      ephemeralPublicKey
+ *  PKEncryptionSchemeRSA_V2:
+ *      wrappedKey
+ */
+- (nullable instancetype)initWithEncryptionScheme:(PKEncryptionScheme)encryptionScheme NS_DESIGNATED_INITIALIZER;
+
+@property (nonatomic, copy, readonly) PKEncryptionScheme encryptionScheme;
+
+/* Display Properties:
+ *  At least one of cardholder name or primary account suffix must be supplied.
+ */
+@property (nonatomic, assign) PKAddPaymentPassStyle style API_AVAILABLE(ios(12.0), watchos(5.0));
+@property (nonatomic, copy, nullable) NSString *cardholderName;
+@property (nonatomic, copy, nullable) NSString *primaryAccountSuffix;
+
+@property (nonatomic, copy) NSArray<PKLabeledValue *> *cardDetails API_AVAILABLE(ios(10.1), watchos(3.1));
+
+@property (nonatomic, copy, nullable) NSString *localizedDescription;
+
+/* Pass Library Filters:
+ *  If the filtered set is empty, then all filter will be ignored.
+ */
+@property (nonatomic, copy, nullable) NSString *primaryAccountIdentifier;
+
+/* Filters introduction page to a specific network - does not function as a restriction.
+ */
+@property (nonatomic, copy, nullable) PKPaymentNetwork paymentNetwork;
+
+/* Filters introduction page to a specific set of images - does not function as a restriction.
+ */
+@property (nonatomic, copy) NSSet<NSString *> *productIdentifiers API_AVAILABLE(ios(12.3), watchos(5.3));
+
+@property (nonatomic, assign) BOOL requiresFelicaSecureElement API_AVAILABLE(ios(10.1), watchos(3.1));
+
+@end
+
+API_AVAILABLE(ios(9.0), watchos(2.0))
+@interface PKAddPaymentPassRequest : NSObject
+
+- (instancetype)init NS_DESIGNATED_INITIALIZER;
+
+@property (nonatomic, copy, nullable) NSData *encryptedPassData;
+@property (nonatomic, copy, nullable) NSData *activationData;
+
+/* Scheme dependent properties:
+ */
+@property (nonatomic, copy, nullable) NSData *ephemeralPublicKey;
+@property (nonatomic, copy, nullable) NSData *wrappedKey;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPaymentPassViewController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPaymentPassViewController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPaymentPassViewController.h	2018-10-19 17:06:05.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPaymentPassViewController.h	2019-06-01 16:41:46.000000000 -0400
@@ -8,73 +8,13 @@
 #if TARGET_OS_IPHONE
 
 #import <UIKit/UIKit.h>
+#import <PassKit/PKAddPaymentPassRequest.h>
 #import <PassKit/PKConstants.h>
-NS_ASSUME_NONNULL_BEGIN
-
-@class PKAddPaymentPassViewController, PKPaymentPass, PKLabeledValue;
-
-typedef NS_ENUM(NSInteger, PKAddPaymentPassError) {
-    PKAddPaymentPassErrorUnsupported,
-    PKAddPaymentPassErrorUserCancelled,
-    PKAddPaymentPassErrorSystemCancelled
-} API_AVAILABLE(ios(9.0));
-
-typedef NS_ENUM(NSInteger, PKAddPaymentPassStyle) {
-    PKAddPaymentPassStylePayment,
-    PKAddPaymentPassStyleAccess
-} API_AVAILABLE(ios(12.0));
-
-API_AVAILABLE(ios(9.0))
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
+#import <PassKit/PKError.h>
 
-@property (nonatomic, copy, readonly) PKEncryptionScheme encryptionScheme;
-
-/* Display Properties:
- *  At least one of cardholder name or primary account suffix must be supplied.
- */
-@property (nonatomic, assign) PKAddPaymentPassStyle style API_AVAILABLE(ios(12.0));
-@property (nonatomic, copy, nullable) NSString *cardholderName;
-@property (nonatomic, copy, nullable) NSString *primaryAccountSuffix;
-
-@property (nonatomic, copy) NSArray<PKLabeledValue *> *cardDetails API_AVAILABLE(ios(10.1));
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
-@property (nonatomic, assign) BOOL requiresFelicaSecureElement API_AVAILABLE(ios(10.1));
-
-@end
-
-NS_CLASS_AVAILABLE_IOS(9_0) @interface PKAddPaymentPassRequest : NSObject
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
+NS_ASSUME_NONNULL_BEGIN
 
-@end
+@class PKAddPaymentPassViewController, PKPaymentPass;
 
 @protocol PKAddPaymentPassViewControllerDelegate<NSObject>
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKError.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKError.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKError.h	2018-10-19 17:06:05.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKError.h	2019-06-01 16:41:46.000000000 -0400
@@ -42,5 +42,11 @@
 extern PKPaymentErrorKey const PKPaymentErrorContactFieldUserInfoKey  API_AVAILABLE(ios(11.0), watchos(4.0)); // a PKContactField the error relates to. Use with PKPaymentShippingContactInvalidError
 extern PKPaymentErrorKey const PKPaymentErrorPostalAddressUserInfoKey API_AVAILABLE(ios(11.0), watchos(4.0)); // if the error relates to PKContactFieldPostalAddress you may set the specific key here
 
+typedef NS_ENUM(NSInteger, PKAddPaymentPassError) {
+    PKAddPaymentPassErrorUnsupported,
+    PKAddPaymentPassErrorUserCancelled,
+    PKAddPaymentPassErrorSystemCancelled
+} API_AVAILABLE(ios(9.0), watchos(6.0));
+
 NS_ASSUME_NONNULL_END
 #endif // __PKERROR_H
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPayment.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPayment.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPayment.h	2018-10-19 17:06:05.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPayment.h	2019-06-01 16:44:16.000000000 -0400
@@ -4,9 +4,9 @@
 //  Copyright (c) 2014 Apple, Inc. All rights reserved.
 //
 
-#if TARGET_OS_IOS
+#if TARGET_OS_IOS && !TARGET_OS_UIKITFORMAC
 #import <AddressBook/ABRecord.h>
-#endif // TARGET_OS_IOS
+#endif // TARGET_OS_IOS && !TARGET_OS_UIKITFORMAC
 #import <PassKit/PKPaymentToken.h>
 
 @class PKShippingMethod;
@@ -28,9 +28,9 @@
 // the requiredBillingAddressFields property of the PKPaymentRequest.
 @property (nonatomic, strong, readonly, nullable) PKContact *billingContact API_AVAILABLE(ios(9.0), watchos(3.0));
 
-#if TARGET_OS_IOS
+#if TARGET_OS_IOS && !TARGET_OS_UIKITFORMAC
 @property (nonatomic, assign, readonly, nullable) ABRecordRef billingAddress API_DEPRECATED("Use billingContact instead", ios(8.0, 9.0)) __WATCHOS_PROHIBITED;
-#endif // TARGET_OS_IOS
+#endif // TARGET_OS_IOS && !TARGET_OS_UIKITFORMAC
 
 // The full shipping address that the user selected for this transaction.  Fields are
 // constrained to those specified in the requiredShippingAddressFields property of the original
@@ -38,9 +38,9 @@
 // the requiredShippingAddressFields property of the PKPaymentRequest.
 @property (nonatomic, strong, readonly, nullable) PKContact *shippingContact API_AVAILABLE(ios(9.0), watchos(3.0));
 
-#if TARGET_OS_IOS
+#if TARGET_OS_IOS && !TARGET_OS_UIKITFORMAC
 @property (nonatomic, assign, readonly, nullable) ABRecordRef shippingAddress API_DEPRECATED("Use shippingContact instead", ios(8.0, 9.0)) __WATCHOS_PROHIBITED;
-#endif // TARGET_OS_IOS
+#endif // TARGET_OS_IOS && !TARGET_OS_UIKITFORMAC
 
 // The shipping method that the user chose.  This property is only set when the
 // application has set the shippingMethods property of the PKPaymentRequest.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationViewController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationViewController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationViewController.h	2018-10-19 17:06:42.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationViewController.h	2019-06-01 16:49:36.000000000 -0400
@@ -8,7 +8,9 @@
 
 #if TARGET_OS_IPHONE
 #import <UIKit/UIKit.h>
+#if !TARGET_OS_UIKITFORMAC
 #import <AddressBook/ABRecord.h>
+#endif
 #else
 #import <AppKit/AppKit.h>
 #import <AddressBook/ABAddressBookC.h>
@@ -102,19 +104,21 @@
                    didSelectShippingMethod:(PKShippingMethod *)shippingMethod
                                 completion:(void (^)(PKPaymentAuthorizationStatus status, NSArray<PKPaymentSummaryItem *> *summaryItems))completion API_DEPRECATED("Use paymentAuthorizationViewController:didSelectShippingMethod:handler: instead to provide more granular errors", ios(8.0, 11.0));
 
+#if !TARGET_OS_UIKITFORMAC
 - (void)paymentAuthorizationViewController:(PKPaymentAuthorizationViewController *)controller
                   didSelectShippingAddress:(ABRecordRef)address
                                 completion:(void (^)(PKPaymentAuthorizationStatus status, NSArray<PKShippingMethod *> *shippingMethods,
                                                      NSArray<PKPaymentSummaryItem *> *summaryItems))completion API_DEPRECATED("ABRecordRef has been deprecated. Please migrate away from this delegate callback as soon as possible.", ios(8.0, 9.0));
+#endif
 
 - (void)paymentAuthorizationViewController:(PKPaymentAuthorizationViewController *)controller
                   didSelectShippingContact:(PKContact *)contact
                                 completion:(void (^)(PKPaymentAuthorizationStatus status, NSArray<PKShippingMethod *> *shippingMethods,
-                                                     NSArray<PKPaymentSummaryItem *> *summaryItems))completion API_DEPRECATED("Use paymentAuthorizationViewController:didSelectShippingContact:handler: instead to provide more granular errors", ios(8.0, 11.0));
+                                                     NSArray<PKPaymentSummaryItem *> *summaryItems))completion API_DEPRECATED("Use paymentAuthorizationViewController:didSelectShippingContact:handler: instead to provide more granular errors", ios(9.0, 11.0));
 
 - (void)paymentAuthorizationViewController:(PKPaymentAuthorizationViewController *)controller
                     didSelectPaymentMethod:(PKPaymentMethod *)paymentMethod
-                                completion:(void (^)(NSArray<PKPaymentSummaryItem *> *summaryItems))completion API_DEPRECATED("Use paymentAuthorizationViewController:didSelectPaymentMethod:handler: instead to provide more granular errors", ios(8.0, 11.0));
+                                completion:(void (^)(NSArray<PKPaymentSummaryItem *> *summaryItems))completion API_DEPRECATED("Use paymentAuthorizationViewController:didSelectPaymentMethod:handler: instead to provide more granular errors", ios(9.0, 11.0));
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentRequest.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentRequest.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentRequest.h	2018-10-19 17:07:14.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentRequest.h	2019-06-01 16:44:16.000000000 -0400
@@ -7,7 +7,7 @@
 #import <Foundation/Foundation.h>
 #import <PassKit/PKConstants.h>
 
-#if TARGET_OS_IOS
+#if TARGET_OS_IOS && !TARGET_OS_UIKITFORMAC
 #import <AddressBook/ABRecord.h>
 #endif // TARGET_OS_IOS
 
@@ -166,7 +166,7 @@
 // issued in the supported countries.
 @property (nonatomic, copy, nullable) NSSet<NSString *> *supportedCountries API_AVAILABLE(ios(11.0), watchos(4.0));
 
-#if TARGET_OS_IOS
+#if TARGET_OS_IOS && !TARGET_OS_UIKITFORMAC
 // These properties have been deprecated and should not be used.
 @property (nonatomic, assign, nullable) ABRecordRef shippingAddress __WATCHOS_PROHIBITED API_DEPRECATED("ABRecordRef has been deprecated, and does not support all available address properties. You should migrate to shippingContact.", ios(8.0, 9.0));
 

```