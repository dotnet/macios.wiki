#PassKit.framework
https://github.com/xamarin/xamarin-macios/pull/8041

``` diff
diff -ruN /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddCarKeyPassConfiguration.h /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddCarKeyPassConfiguration.h
--- /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddCarKeyPassConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddCarKeyPassConfiguration.h	2020-02-28 10:42:19.000000000 -0500
@@ -0,0 +1,23 @@
+//
+//  PKAddCarKeyPassConfiguration.h
+//  PassKit
+//
+//  Copyright © 2020 Apple, Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import "PKAddSecureElementPassConfiguration.h"
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(13.4))
+@interface PKAddCarKeyPassConfiguration : PKAddSecureElementPassConfiguration
+
+- (instancetype)init;
+
+@property (nonatomic, copy) NSString *password;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddSecureElementPassConfiguration.h /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddSecureElementPassConfiguration.h
--- /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddSecureElementPassConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddSecureElementPassConfiguration.h	2020-02-28 10:42:19.000000000 -0500
@@ -0,0 +1,24 @@
+//
+//  PKAddSecureElementPassConfiguration.h
+//  PassKit
+//
+//  Copyright © 2020 Apple, Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(13.4))
+@interface PKAddSecureElementPassConfiguration : NSObject
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@property (nonatomic, copy, nullable) NSString *issuerIdentifier;
+@property (nonatomic, copy, nullable) NSString *localizedDescription;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddSecureElementPassViewController.h /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddSecureElementPassViewController.h
--- /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddSecureElementPassViewController.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddSecureElementPassViewController.h	2020-02-28 10:42:19.000000000 -0500
@@ -0,0 +1,38 @@
+//
+//  PKAddSecureElementPassViewController.h
+//  PassKit
+//
+//  Copyright © 2020 Apple, Inc. All rights reserved.
+//
+#if TARGET_OS_IPHONE
+
+#import <UIKit/UIKit.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class PKSecureElementPass;
+@class PKAddSecureElementPassConfiguration;
+@class PKAddSecureElementPassViewController;
+
+@protocol PKAddSecureElementPassViewControllerDelegate <NSObject>
+
+- (void)addSecureElementPassViewController:(PKAddSecureElementPassViewController *)controller
+          didFinishAddingSecureElementPass:(nullable PKSecureElementPass *)pass
+                                     error:(nullable NSError *)error;
+@end
+
+API_AVAILABLE(ios(13.4))
+@interface PKAddSecureElementPassViewController : UIViewController
+
++ (BOOL)canAddSecureElementPassWithConfiguration:(PKAddSecureElementPassConfiguration *)configuration NS_SWIFT_NAME(canAddSecureElementPass(configuration:));
+
+- (nullable instancetype)initWithConfiguration:(PKAddSecureElementPassConfiguration *)configuration
+                                      delegate:(nullable id<PKAddSecureElementPassViewControllerDelegate>)delegate;
+
+@property (nonatomic, weak, nullable) id<PKAddSecureElementPassViewControllerDelegate> delegate;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif // TARGET_OS_IPHONE
diff -ruN /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKError.h /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKError.h
--- /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKError.h	2020-02-13 14:28:41.000000000 -0500
+++ /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKError.h	2020-02-28 10:42:18.000000000 -0500
@@ -48,5 +48,16 @@
     PKAddPaymentPassErrorSystemCancelled
 } API_AVAILABLE(ios(9.0), watchos(6.0));
 
+extern NSString * const PKAddSecureElementPassErrorDomain API_AVAILABLE(ios(13.4));
+
+typedef NS_ERROR_ENUM(PKAddSecureElementPassErrorDomain, PKAddSecureElementPassErrorCode) {
+    PKAddSecureElementPassUnknownError,
+    PKAddSecureElementPassUserCanceledError,
+    PKAddSecureElementPassUnavailableError,
+    PKAddSecureElementPassInvalidConfigurationError,
+    PKAddSecureElementPassDeviceNotSupportedError,
+    PKAddSecureElementPassDeviceNotReadyError,
+} API_AVAILABLE(ios(13.4));
+
 NS_ASSUME_NONNULL_END
 #endif // __PKERROR_H
diff -ruN /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPass.h /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPass.h
--- /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPass.h	2020-02-13 14:28:42.000000000 -0500
+++ /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPass.h	2020-02-28 10:42:19.000000000 -0500
@@ -12,11 +12,14 @@
 
 typedef NS_ENUM(NSUInteger, PKPassType) {
     PKPassTypeBarcode,
-    PKPassTypePayment,
+    PKPassTypeSecureElement API_AVAILABLE(macos(10.15.4), ios(13.4), watchos(6.2)),
+    PKPassTypePayment API_DEPRECATED("Use PKPassTypeSecureElement instead", macos(10.12, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), watchos(3.0, API_TO_BE_DEPRECATED)) = PKPassTypeSecureElement,
+    
     PKPassTypeAny = ~(NSUInteger)0
 } API_AVAILABLE(ios(8.0), watchos(3.0));
 
 @class PKPaymentPass;
+@class PKSecureElementPass;
 
 #if TARGET_OS_IPHONE
 @class UIImage;
@@ -28,7 +31,8 @@
 - (nullable instancetype)initWithData:(NSData *)data error:(NSError **)error;
 
 @property (nonatomic, assign, readonly) PKPassType           passType API_AVAILABLE(ios(8.0), watchos(3.0));
-@property (nonatomic, readonly, nullable) PKPaymentPass      *paymentPass API_AVAILABLE(ios(8.0), watchos(3.0));
+@property (nonatomic, readonly, nullable) PKPaymentPass      *paymentPass API_DEPRECATED("Use -[PKPass secureElementPass] instead", macos(10.12, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), watchos(3.0, API_TO_BE_DEPRECATED));
+@property (nonatomic, readonly, nullable) PKSecureElementPass *secureElementPass API_AVAILABLE(macos(10.15.4), ios(13.4), watchos(6.2));
 
 @property (nonatomic, copy, readonly) NSString               *serialNumber;
 @property (nonatomic, copy, readonly) NSString               *passTypeIdentifier;
diff -ruN /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPassLibrary.h /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPassLibrary.h
--- /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPassLibrary.h	2020-02-13 14:41:32.000000000 -0500
+++ /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPassLibrary.h	2020-02-28 10:40:05.000000000 -0500
@@ -44,7 +44,9 @@
 + (BOOL)isPaymentPassActivationAvailable API_DEPRECATED("Use -[PKPassLibrary isPaymentPassActivationAvailable] instead", ios(8.0, 9.0));
 
 // If this pass library supports activating payment passes, this method will return YES. Otherwise, NO will be returned.
-- (BOOL)isPaymentPassActivationAvailable API_AVAILABLE(ios(9.0));
+- (BOOL)isPaymentPassActivationAvailable API_DEPRECATED("Use -[PKPassLibrary isSecureElementPassActivationAvailable] instead", ios(9.0, API_TO_BE_DEPRECATED));
+
+@property(nonatomic, assign, readonly, getter=isSecureElementPassActivationAvailable) BOOL secureElementPassActivationAvailable API_AVAILABLE(ios(13.4));
 
 // These return only local passes the process is entitled to access.
 - (NSArray<PKPass *> *)passes;
@@ -52,7 +54,9 @@
 - (NSArray<PKPass *> *)passesOfType:(PKPassType)passType API_AVAILABLE(ios(8.0), watchos(3.0));
 
 // This returns the remote payment passes from attached devices
-- (NSArray<PKPaymentPass *> *)remotePaymentPasses API_AVAILABLE(ios(9.0));
+- (NSArray<PKPaymentPass *> *)remotePaymentPasses API_DEPRECATED("Use -[PKPassLibrary remoteSecureElementPasses] instead", ios(9.0, API_TO_BE_DEPRECATED));
+
+@property(nonatomic, copy, readonly) NSArray<PKSecureElementPass *> *remoteSecureElementPasses API_AVAILABLE(ios(13.4));
 
 - (void)removePass:(PKPass *)pass;
 
@@ -75,22 +79,26 @@
 - (void)openPaymentSetup API_AVAILABLE(ios(8.3)) __WATCHOS_PROHIBITED;
 
 // Presents the pass for use above the current application. The pass must already be in the pass library for this to have effect.
-- (void)presentPaymentPass:(PKPaymentPass *)pass API_AVAILABLE(ios(10.0)) __WATCHOS_PROHIBITED;
+- (void)presentPaymentPass:(PKPaymentPass *)pass API_DEPRECATED("Use -[PKPassLibrary remoteSecureElementPasses] instead", ios(10.0, API_TO_BE_DEPRECATED)) __WATCHOS_PROHIBITED;
+- (void)presentSecureElementPass:(PKSecureElementPass *)pass API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(watchos);
+
 
 // Returns YES if either the current device or an attached device both supports adding payment passes and does not already contain
 // a payment pass with the supplied primary account identifier.
-- (BOOL)canAddPaymentPassWithPrimaryAccountIdentifier:(NSString *)primaryAccountIdentifier API_AVAILABLE(ios(9.0));
+- (BOOL)canAddPaymentPassWithPrimaryAccountIdentifier:(NSString *)primaryAccountIdentifier API_DEPRECATED("Use -[PKPassLibrary canAddSecureElementPassWithPrimaryAccountIdentifier] instead", ios(9.0, API_TO_BE_DEPRECATED));
+- (BOOL)canAddSecureElementPassWithPrimaryAccountIdentifier:(NSString *)primaryAccountIdentifier NS_SWIFT_NAME(canAddSecureElementPass(primaryAccountIdentifier:)) API_AVAILABLE(ios(13.4));
 
 // If the library can add Felica passes, this method will return YES. Otherwise, NO will be returned.
 - (BOOL)canAddFelicaPass API_AVAILABLE(ios(10.1), watchos(3.1));
 
 // These methods may be utilized to activate a payment pass that is provisioned but currently in the inactive state, by providing
 // either a cryptographic OTP, or an activation code.
-- (void)activatePaymentPass:(PKPaymentPass *)paymentPass withActivationData:(NSData *)activationData completion:(nullable void(^)(BOOL success, NSError *error))completion API_AVAILABLE(ios(8.0)) __WATCHOS_PROHIBITED;
+- (void)activatePaymentPass:(PKPaymentPass *)paymentPass withActivationData:(NSData *)activationData completion:(nullable void(^)(BOOL success, NSError *error))completion API_DEPRECATED("Use activateSecureElementPass:withActivationData:completion: instead", ios(8.0, API_TO_BE_DEPRECATED));
 - (void)activatePaymentPass:(PKPaymentPass *)paymentPass withActivationCode:(NSString *)activationCode completion:(nullable void(^)(BOOL success, NSError *error))completion API_DEPRECATED("Use activatePaymentPass:withActivationData:completion: instead", ios(8.0, 9.0)) __WATCHOS_PROHIBITED;
+- (void)activateSecureElementPass:(PKSecureElementPass *)secureElementPass withActivationData:(NSData *)activationData completion:(nullable void(^)(BOOL success, NSError * _Nullable error))completion NS_SWIFT_NAME(activate(_:activationData:completion:)) API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(watchos);
 
 // Sign a payload using the pass
-- (void)signData:(NSData *)signData withPaymentPass:(PKPaymentPass *)paymentPass completion:(void(^)(NSData *signedData, NSData *signature, NSError *error))completion API_AVAILABLE(ios(13.4), watchos(6.2));
+- (void)signData:(NSData *)signData withSecureElementPass:(PKSecureElementPass *)secureElementPass completion:(void(^)(NSData * _Nullable signedData, NSData * _Nullable signature, NSError * _Nullable error))completion NS_SWIFT_NAME(sign(_:using:completion:)) API_AVAILABLE(ios(13.4), watchos(6.2));
 @end
 
 // This notification is issued by a library instance, with that instance as the sender.  If there are no instantiated library objects,
diff -ruN /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentMethod.h /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentMethod.h
--- /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentMethod.h	2020-02-13 14:28:41.000000000 -0500
+++ /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentMethod.h	2020-02-28 10:42:19.000000000 -0500
@@ -12,6 +12,7 @@
 
 @class CNContact;
 @class PKPaymentPass;
+@class PKSecureElementPass;
 
 NS_ASSUME_NONNULL_BEGIN
 API_AVAILABLE(ios(9.0), watchos(3.0))
@@ -37,7 +38,8 @@
 @property (nonatomic, readonly) PKPaymentMethodType type;
 
 // The payment pass - will only be provided if your app is entitled to view the pass in question
-@property (nonatomic, copy, readonly, nullable) PKPaymentPass *paymentPass;
+@property (nonatomic, copy, readonly, nullable) PKPaymentPass *paymentPass API_DEPRECATED("Use -[PKPass secureElementPass] instead", macos(10.12, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), watchos(3.0, API_TO_BE_DEPRECATED));
+@property (nonatomic, copy, readonly, nullable) PKSecureElementPass *secureElementPass API_AVAILABLE(ios(13.4), macos(10.15.4), watchos(6.2));
 
 // A partially redacted billing address. Only available if no shipping address info was requested.
 @property (nonatomic, copy, readonly, nullable) CNContact *billingAddress API_AVAILABLE(ios(13.0), watchos(6.0));
diff -ruN /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentPass.h /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentPass.h
--- /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentPass.h	2020-02-13 14:28:42.000000000 -0500
+++ /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentPass.h	2020-02-28 10:42:19.000000000 -0500
@@ -8,7 +8,7 @@
 #ifndef __PKPAYMENTPASS_H
 #define __PKPAYMENTPASS_H
 
-#import <PassKit/PKPass.h>
+#import <PassKit/PKSecureElementPass.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -18,17 +18,12 @@
     PKPaymentPassActivationStateActivating,
     PKPaymentPassActivationStateSuspended,
     PKPaymentPassActivationStateDeactivated
-} API_AVAILABLE(ios(8.0), watchos(3.0));
-
+} API_DEPRECATED("Use PKSecureElementPassActivationState instead", macos(10.12, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), watchos(3.0, API_TO_BE_DEPRECATED));
 
 API_AVAILABLE(ios(8.0), watchos(3.0))
-@interface PKPaymentPass : PKPass
+@interface PKPaymentPass : PKSecureElementPass
 
-@property (nonatomic, copy, readonly) NSString *primaryAccountIdentifier;
-@property (nonatomic, copy, readonly) NSString *primaryAccountNumberSuffix;
-@property (weak, readonly) NSString *deviceAccountIdentifier;
-@property (weak, readonly) NSString *deviceAccountNumberSuffix;
-@property (nonatomic, readonly) PKPaymentPassActivationState activationState;
+@property (nonatomic, readonly) PKPaymentPassActivationState activationState API_DEPRECATED("Use [PKSecureElementPass passActivationState] instead", macos(10.12, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), watchos(3.0, API_TO_BE_DEPRECATED));
 
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKSecureElementPass.h /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKSecureElementPass.h
--- /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKSecureElementPass.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKSecureElementPass.h	2020-02-28 10:42:19.000000000 -0500
@@ -0,0 +1,39 @@
+//
+//  PKSecureElementPass.h
+//  PassKit
+//
+//  Copyright © 2020 Apple, Inc. All rights reserved.
+//
+
+#ifndef __PKSECUREELEMENTPASS_H
+#define __PKSECUREELEMENTPASS_H
+
+#import <PassKit/PKPass.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_ENUM(NSInteger, PKSecureElementPassActivationState) {
+    PKSecureElementPassActivationStateActivated,
+    PKSecureElementPassActivationStateRequiresActivation,
+    PKSecureElementPassActivationStateActivating,
+    PKSecureElementPassActivationStateSuspended,
+    PKSecureElementPassActivationStateDeactivated,
+} NS_SWIFT_NAME(PKSecureElementPass.PassActivationState) API_AVAILABLE(macos(10.15.4), ios(13.4), watchos(6.2));
+
+API_AVAILABLE(macos(10.15.4), ios(13.4), watchos(6.2))
+@interface PKSecureElementPass : PKPass
+
+@property (nonatomic, copy, readonly) NSString *primaryAccountIdentifier;
+@property (nonatomic, copy, readonly) NSString *primaryAccountNumberSuffix;
+@property (strong, readonly) NSString *deviceAccountIdentifier;
+@property (strong, readonly) NSString *deviceAccountNumberSuffix;
+@property (nonatomic, readonly) PKSecureElementPassActivationState passActivationState;
+
+@property (nonatomic, copy, readonly, nullable) NSString *devicePassIdentifier;
+@property (nonatomic, copy, readonly, nullable) NSString *pairedTerminalIdentifier;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif // __PKSECUREELEMENTPASS_H
diff -ruN /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.h /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.h
--- /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.h	2020-02-13 14:28:42.000000000 -0500
+++ /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.h	2020-02-28 10:42:19.000000000 -0500
@@ -8,6 +8,7 @@
 #import <PassKit/PKConstants.h>
 #import <PassKit/PKObject.h>
 #import <PassKit/PKPass.h>
+#import <PassKit/PKSecureElementPass.h>
 #import <PassKit/PKPaymentPass.h>
 #import <PassKit/PKError.h>
 #import <PassKit/PKPassLibrary.h>

```