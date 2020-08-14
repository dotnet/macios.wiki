# PassKit.framework
https://github.com/xamarin/xamarin-macios/pull/9218

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddCarKeyPassConfiguration.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddCarKeyPassConfiguration.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddCarKeyPassConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddCarKeyPassConfiguration.h	2020-06-18 00:29:56.000000000 -0400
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
+#import <PassKit/PKAddSecureElementPassConfiguration.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(watchos, tvos)
+@interface PKAddCarKeyPassConfiguration : PKAddSecureElementPassConfiguration
+
+- (instancetype)init;
+
+@property (nonatomic, copy) NSString *password;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPassButton.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPassButton.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPassButton.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPassButton.h	2020-06-18 00:29:56.000000000 -0400
@@ -0,0 +1,36 @@
+//
+//  PKAddPassButton.h
+//  PassKit
+//
+//  Copyright © 2015 Apple, Inc. All rights reserved.
+//
+
+#import <TargetConditionals.h>
+
+#if TARGET_OS_IOS
+
+#import <UIKit/UIKit.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_ENUM(NSInteger, PKAddPassButtonStyle) {
+    PKAddPassButtonStyleBlack = 0,
+    PKAddPassButtonStyleBlackOutline,
+} API_AVAILABLE(ios(9.0));
+
+// Use PKAddPassButton to show an "Add to Apple Wallet" button. Two types are available for barcode or payment passes.
+// Refer to the Apple Pay developer documentation for more information on how to use this class
+API_AVAILABLE(ios(9.0))
+@interface PKAddPassButton : UIButton
+
++ (instancetype)addPassButtonWithStyle:(PKAddPassButtonStyle)addPassButtonStyle;
+
+- (instancetype)initWithAddPassButtonStyle:(PKAddPassButtonStyle)style NS_DESIGNATED_INITIALIZER;
+
+@property (nonatomic, assign) PKAddPassButtonStyle addPassButtonStyle UI_APPEARANCE_SELECTOR;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPassesViewController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPassesViewController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPassesViewController.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPassesViewController.h	2020-06-18 00:29:56.000000000 -0400
@@ -0,0 +1,40 @@
+//
+//  PKAddPassesViewController.h
+//  PassKit
+//
+//  Copyright (c) 2011 Apple, Inc. All rights reserved.
+//
+
+#import <TargetConditionals.h>
+
+#if TARGET_OS_IPHONE
+
+#import <UIKit/UIKit.h>
+
+@class PKPass;
+@class PKAddPassesViewController;
+
+NS_ASSUME_NONNULL_BEGIN
+
+@protocol PKAddPassesViewControllerDelegate <NSObject>
+@optional
+-(void)addPassesViewControllerDidFinish:(PKAddPassesViewController *)controller; // delegate should dismiss presentation
+@end
+
+API_AVAILABLE(ios(6.0))
+@interface PKAddPassesViewController : UIViewController
+
+/* controller should be presented with -presentViewController:animated:completion:
+ pass should be a pass you want the user to add.
+ */
+- (nullable instancetype)initWithPass:(PKPass *)pass;
+- (nullable instancetype)initWithPasses:(NSArray<PKPass *> *)passes API_AVAILABLE(ios(7.0));
++ (BOOL)canAddPasses API_AVAILABLE(ios(8.0));
+
+@property(nonatomic, weak, nullable) id <PKAddPassesViewControllerDelegate> delegate;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPaymentPassRequest.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPaymentPassRequest.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPaymentPassRequest.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPaymentPassRequest.h	2020-06-18 00:29:57.000000000 -0400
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
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPaymentPassViewController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPaymentPassViewController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPaymentPassViewController.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPaymentPassViewController.h	2020-06-18 00:29:56.000000000 -0400
@@ -0,0 +1,56 @@
+//
+//  PKAddPaymentPassViewController.h
+//  PassKit
+//
+//  Copyright © 2015 Apple, Inc. All rights reserved.
+//
+
+#import <TargetConditionals.h>
+
+#if TARGET_OS_IPHONE
+
+#import <UIKit/UIKit.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class PKAddPaymentPassRequest;
+@class PKAddPaymentPassRequestConfiguration;
+@class PKAddPaymentPassViewController;
+@class PKPaymentPass;
+
+API_AVAILABLE(ios(9.0))
+@protocol PKAddPaymentPassViewControllerDelegate<NSObject>
+
+/* Certificates is an array of NSData, each a DER encoded X.509 certificate, with the leaf first and root last.
+ * The continuation handler must be called within 20 seconds or an error will be displayed. 
+ * Subsequent to timeout, the continuation handler is invalid and invocations will be ignored.
+ */
+- (void)addPaymentPassViewController:(PKAddPaymentPassViewController *)controller
+ generateRequestWithCertificateChain:(NSArray<NSData *> *)certificates
+                               nonce:(NSData *)nonce
+                      nonceSignature:(NSData *)nonceSignature
+                   completionHandler:(void(^)(PKAddPaymentPassRequest *request))handler;
+
+/* Error parameter will use codes from the PKAddPaymentPassError enumeration, using the PKPassKitErrorDomain domain.
+ */
+- (void)addPaymentPassViewController:(PKAddPaymentPassViewController *)controller didFinishAddingPaymentPass:(nullable PKPaymentPass *)pass error:(nullable NSError *)error;
+
+@end
+
+API_AVAILABLE(ios(9.0))
+@interface PKAddPaymentPassViewController : UIViewController
+
++ (BOOL)canAddPaymentPass;
+
+/* This controller should be presented with -[UIViewController presentViewController:animated:completion:].
+ */
+- (nullable instancetype)initWithRequestConfiguration:(PKAddPaymentPassRequestConfiguration *)configuration
+                                             delegate:(nullable id<PKAddPaymentPassViewControllerDelegate>)delegate NS_DESIGNATED_INITIALIZER;
+
+@property (nonatomic, weak, nullable) id<PKAddPaymentPassViewControllerDelegate> delegate;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif // TARGET_OS_IPHONE
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddSecureElementPassConfiguration.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddSecureElementPassConfiguration.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddSecureElementPassConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddSecureElementPassConfiguration.h	2020-06-18 00:29:56.000000000 -0400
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
+API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(watchos, tvos)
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
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddSecureElementPassViewController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddSecureElementPassViewController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddSecureElementPassViewController.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddSecureElementPassViewController.h	2020-06-18 00:29:56.000000000 -0400
@@ -0,0 +1,42 @@
+//
+//  PKAddSecureElementPassViewController.h
+//  PassKit
+//
+//  Copyright © 2020 Apple, Inc. All rights reserved.
+//
+
+#import <TargetConditionals.h>
+
+#if TARGET_OS_IOS
+
+#import <UIKit/UIKit.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class PKSecureElementPass;
+@class PKAddSecureElementPassConfiguration;
+@class PKAddSecureElementPassViewController;
+
+API_AVAILABLE(ios(13.4))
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
+#endif // TARGET_OS_IOS
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddTicketConfiguration.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddTicketConfiguration.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddTicketConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddTicketConfiguration.h	2020-06-18 00:29:56.000000000 -0400
@@ -0,0 +1,56 @@
+//
+//  PKAddTicketConfiguration.h
+//  PassKit
+//
+//  Copyright © 2020 Apple, Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <CoreGraphics/CGImage.h>
+
+#import <PassKit/PKAddSecureElementPassConfiguration.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos)
+@interface PKTicketMetadata : NSObject
+
+- (nullable instancetype)initWithProvisioningCredentialIdentifier:(NSString *)credentialIdentifier
+                                      cardConfigurationIdentifier:(NSString *)cardConfigurationIdentifier
+                                        sharingInstanceIdentifier:(NSString *)sharingInstanceIdentifier
+                                               passThumbnailImage:(nullable CGImageRef)passThumbnailImage
+                                                 ownerDisplayName:(NSString *)ownerDisplayName
+                                             localizedDescription:(NSString *)localizedDescription;
+
+@property (nonatomic, strong, readonly) NSString *credentialIdentifier;
+@property (nonatomic, strong, readonly) NSString *cardConfigurationIdentifier;
+@property (nonatomic, strong, readonly) NSString *sharingInstanceIdentifier;
+
+@property (nonatomic, readonly) CGImageRef passThumbnailImage CF_RETURNS_NOT_RETAINED;
+
+@property (nonatomic, strong, readonly) NSString *localizedDescription;
+@property (nonatomic, strong, readonly) NSString *ownerDisplayName;
+
+@end
+
+typedef NS_ENUM(NSUInteger, PKAddTicketConfigurationPrimaryAction) {
+    PKAddTicketConfigurationPrimaryActionAdd,
+    PKAddTicketConfigurationPrimaryActionShare
+} API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos);
+
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos)
+@interface PKAddTicketConfiguration : PKAddSecureElementPassConfiguration
+
+- (instancetype)initWithPrimaryAction:(PKAddTicketConfigurationPrimaryAction)action
+                      ticketsMetadata:(NSArray<PKTicketMetadata *> *)metadata
+         provisioningPolicyIdentifier:(NSString *)policyIdentifier;
+
+- (void)preflightWithCompletion:(void (^)(BOOL))completion;
+
+@property (nonatomic, readonly) PKAddTicketConfigurationPrimaryAction primaryAction;
+@property (nonatomic, strong, readonly) NSArray<PKTicketMetadata *> *ticketsMetadata;
+@property (nonatomic, strong, readonly) NSString *provisioningPolicyIdentifier;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKBarcodeEventMetadataRequest.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKBarcodeEventMetadataRequest.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKBarcodeEventMetadataRequest.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKBarcodeEventMetadataRequest.h	2020-06-18 00:29:56.000000000 -0400
@@ -0,0 +1,70 @@
+//
+//  PKBarcodeEventMetadataRequest.h
+//  PassKit
+//
+//  Copyright © 2020 Apple, Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(14.0), watchos(7.0))
+@interface PKBarcodeEventMetadataRequest : NSObject
+
+@property (nonatomic, readonly, copy) NSString *deviceAccountIdentifier;
+@property (nonatomic, readonly, copy) NSString *lastUsedBarcodeIdentifier;
+
+@end
+
+API_AVAILABLE(ios(14.0), watchos(7.0))
+@interface PKBarcodeEventMetadataResponse : NSObject
+
+- (instancetype)initWithPaymentInformation:(NSData *)paymentInformation;
+
+@property (nonatomic, copy) NSData *paymentInformation;
+
+@end
+
+API_AVAILABLE(ios(14.0), watchos(7.0))
+@interface PKBarcodeEventSignatureRequest : NSObject
+
+@property (nonatomic, readonly, copy) NSString *deviceAccountIdentifier;
+@property (nonatomic, readonly, copy) NSString *transactionIdentifier;
+@property (nonatomic, readonly, copy) NSString *barcodeIdentifier;
+@property (nonatomic, readonly, copy) NSString *rawMerchantName;
+@property (nonatomic, readonly, copy) NSString *merchantName;
+@property (nonatomic, readonly, strong) NSDate *transactionDate;
+@property (nonatomic, readonly, copy) NSString *currencyCode;
+@property (nonatomic, readonly, strong) NSNumber *amount;
+@property (nonatomic, readonly, copy) NSString *transactionStatus;
+@property (nonatomic, readonly, copy) NSData *partialSignature;
+
+@end
+
+API_AVAILABLE(ios(14.0), watchos(7.0))
+@interface PKBarcodeEventSignatureResponse : NSObject
+
+- (instancetype)initWithSignedData:(NSData *)signedData;
+
+@property (nonatomic, copy) NSData *signedData;
+
+@end
+
+typedef NS_ENUM(NSInteger, PKBarcodeEventConfigurationDataType) {
+    PKBarcodeEventConfigurationDataTypeUnknown,
+    PKBarcodeEventConfigurationDataTypeSigningKeyMaterial,
+    PKBarcodeEventConfigurationDataTypeSigningCertificate
+} API_AVAILABLE(ios(14.0), watchos(7.0));
+
+API_AVAILABLE(ios(14.0), watchos(7.0))
+@interface PKBarcodeEventConfigurationRequest : NSObject
+
+@property (nonatomic, readonly) NSString *deviceAccountIdentifier;
+@property (nonatomic, readonly) NSData *configurationData;
+@property (nonatomic, readonly) PKBarcodeEventConfigurationDataType configurationDataType;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKConstants.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKConstants.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKConstants.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKConstants.h	2020-06-18 10:56:16.000000000 -0400
@@ -0,0 +1,87 @@
+//
+//  PKConstants.h
+//  PassKit
+//
+//  Copyright © 2015 Apple, Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#ifndef PKCONSTANTS_H
+#define PKCONSTANTS_H
+
+typedef NSString * PKEncryptionScheme NS_STRING_ENUM;
+extern PKEncryptionScheme const PKEncryptionSchemeECC_V2 API_AVAILABLE(ios(9.0));
+extern PKEncryptionScheme const PKEncryptionSchemeRSA_V2 API_AVAILABLE(ios(10.0));
+
+typedef NSString * PKPaymentNetwork NS_EXTENSIBLE_STRING_ENUM;
+extern PKPaymentNetwork const PKPaymentNetworkAmex API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0));
+extern PKPaymentNetwork const PKPaymentNetworkCarteBancaire API_DEPRECATED("Use PKPaymentNetworkCartesBancaires instead.", macos(10.13, 10.16), ios(10.3, 11.0), watchos(3.2, 4.0));
+extern PKPaymentNetwork const PKPaymentNetworkCarteBancaires API_DEPRECATED("Use PKPaymentNetworkCartesBancaires instead.", macos(10.13, 10.16), ios(11.0, 11.2), watchos(4.0, 4.2));
+extern PKPaymentNetwork const PKPaymentNetworkCartesBancaires API_AVAILABLE(macos(10.16), ios(11.2), watchos(4.2));
+extern PKPaymentNetwork const PKPaymentNetworkChinaUnionPay API_AVAILABLE(macos(10.16), ios(9.2), watchos(3.0));
+extern PKPaymentNetwork const PKPaymentNetworkDiscover API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
+extern PKPaymentNetwork const PKPaymentNetworkEftpos API_AVAILABLE(macos(10.16), ios(12.0), watchos(5.0));
+extern PKPaymentNetwork const PKPaymentNetworkElectron API_AVAILABLE(macos(10.16), ios(12.0), watchos(5.0));
+extern PKPaymentNetwork const PKPaymentNetworkElo API_AVAILABLE(macos(10.16), ios(12.1.1), watchos(5.1.2));
+extern PKPaymentNetwork const PKPaymentNetworkIDCredit API_AVAILABLE(macos(10.16), ios(10.3), watchos(3.2));
+extern PKPaymentNetwork const PKPaymentNetworkInterac API_AVAILABLE(macos(10.16), ios(9.2), watchos(3.0));
+extern PKPaymentNetwork const PKPaymentNetworkJCB API_AVAILABLE(macos(10.16), ios(10.1), watchos(3.1));
+extern PKPaymentNetwork const PKPaymentNetworkMada API_AVAILABLE(macos(10.16), ios(12.1.1), watchos(5.1.2));
+extern PKPaymentNetwork const PKPaymentNetworkMaestro API_AVAILABLE(macos(10.16), ios(12.0), watchos(5.0));
+extern PKPaymentNetwork const PKPaymentNetworkMasterCard API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0));
+extern PKPaymentNetwork const PKPaymentNetworkPrivateLabel API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
+extern PKPaymentNetwork const PKPaymentNetworkQuicPay API_AVAILABLE(macos(10.16), ios(10.3), watchos(3.2));
+extern PKPaymentNetwork const PKPaymentNetworkSuica API_AVAILABLE(macos(10.16), ios(10.1), watchos(3.1));
+extern PKPaymentNetwork const PKPaymentNetworkVisa API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0));
+extern PKPaymentNetwork const PKPaymentNetworkVPay API_AVAILABLE(macos(10.16), ios(12.0), watchos(5.0));
+extern PKPaymentNetwork const PKPaymentNetworkAlipay API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0));
+
+typedef NSString * PKContactField NS_STRING_ENUM;
+extern PKContactField const PKContactFieldPostalAddress API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+extern PKContactField const PKContactFieldEmailAddress  API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+extern PKContactField const PKContactFieldPhoneNumber   API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+extern PKContactField const PKContactFieldName          API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+extern PKContactField const PKContactFieldPhoneticName  API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+
+
+typedef NS_ENUM(NSInteger, PKPaymentAuthorizationStatus) {
+    PKPaymentAuthorizationStatusSuccess, // Merchant auth'd (or expects to auth) the transaction successfully.
+    PKPaymentAuthorizationStatusFailure, // Merchant failed to auth the transaction.
+
+    PKPaymentAuthorizationStatusInvalidBillingPostalAddress API_DEPRECATED("Use PKPaymentAuthorizationResult with PKPaymentAuthorizationStatusFailure and include the result of -paymentBillingAddressInvalidErrorWithKey:localizedDescription: in the errors array.", ios(8.0, 11.0), watchos(3.0, 4.0)),  // Supplied billing address is insufficient or otherwise invalid
+    PKPaymentAuthorizationStatusInvalidShippingPostalAddress API_DEPRECATED("Use PKPaymentAuthorizationResult with PKPaymentAuthorizationStatusFailure and include the result of -paymentShippingAddressInvalidErrorWithKey:localizedDescription: in the errors array.", ios(8.0, 11.0), watchos(3.0, 4.0)), // Supplied postal address is insufficient or otherwise invalid
+    PKPaymentAuthorizationStatusInvalidShippingContact API_DEPRECATED("Use PKPaymentAuthorizationResult with PKPaymentAuthorizationStatusFailure and include the result of -paymentContactInvalidErrorWithContactField:localizedDescription: in the errors array.", ios(8.0, 11.0), watchos(3.0, 4.0)), // Supplied contact information is insufficient or otherwise invalid
+
+    PKPaymentAuthorizationStatusPINRequired API_AVAILABLE(macos(10.16), ios(9.2), watchos(3.0)),  // Transaction requires PIN entry.
+    PKPaymentAuthorizationStatusPINIncorrect API_AVAILABLE(macos(10.16), ios(9.2), watchos(3.0)), // PIN was not entered correctly, retry.
+    PKPaymentAuthorizationStatusPINLockout API_AVAILABLE(macos(10.16), ios(9.2), watchos(3.0)),    // PIN retry limit exceeded.
+} API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0));
+
+typedef NS_ENUM(NSInteger, PKPaymentButtonStyle) {
+    PKPaymentButtonStyleWhite = 0,
+    PKPaymentButtonStyleWhiteOutline,
+    PKPaymentButtonStyleBlack,
+    PKPaymentButtonStyleAutomatic API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0)) // Automatically switches appearance based on the user interface style
+} API_AVAILABLE(macos(10.16), ios(8.3), watchos(3.0));
+
+typedef NS_ENUM(NSInteger, PKPaymentButtonType) {
+    PKPaymentButtonTypePlain = 0,
+    PKPaymentButtonTypeBuy,
+    PKPaymentButtonTypeSetUp API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0)),
+    PKPaymentButtonTypeInStore API_AVAILABLE(macos(10.16), ios(10.0), watchos(3.0)),
+    PKPaymentButtonTypeDonate  API_AVAILABLE(macos(10.16), ios(10.2), watchos(3.2)),
+    PKPaymentButtonTypeCheckout  API_AVAILABLE(macos(10.16), ios(12.0), watchos(5.0)),
+    PKPaymentButtonTypeBook  API_AVAILABLE(macos(10.16), ios(12.0), watchos(5.0)),
+    PKPaymentButtonTypeSubscribe  API_AVAILABLE(macos(10.16), ios(12.0), watchos(5.0)),
+    PKPaymentButtonTypeReload  API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0)),
+    PKPaymentButtonTypeAddMoney  API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0)),
+    PKPaymentButtonTypeTopUp  API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0)),
+    PKPaymentButtonTypeOrder  API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0)),
+    PKPaymentButtonTypeRent  API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0)),
+    PKPaymentButtonTypeSupport  API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0)),
+    PKPaymentButtonTypeContribute  API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0)),
+    PKPaymentButtonTypeTip  API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0))
+} API_AVAILABLE(macos(10.16), ios(8.3), watchos(3.0));
+
+#endif // PKCONSTANTS_H
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKContact.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKContact.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKContact.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKContact.h	2020-06-18 00:29:56.000000000 -0400
@@ -0,0 +1,32 @@
+//
+//  PKContact.h
+//
+//  Copyright © 2015 Apple, Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#if !TARGET_OS_TV
+#import <Contacts/Contacts.h>
+#endif
+
+API_AVAILABLE(macos(10.12), ios(9.0), watchos(3.0))
+@interface PKContact : NSObject
+
+@property (nonatomic, strong, nullable) NSPersonNameComponents *name;
+
+#if TARGET_OS_TV
+@property (nonatomic, strong, nullable) id postalAddress;
+@property (nonatomic, strong, nullable) id phoneNumber;
+#else
+@property (nonatomic, strong, nullable) CNPostalAddress *postalAddress;
+@property (nonatomic, strong, nullable) CNPhoneNumber   *phoneNumber;
+#endif
+
+@property (nonatomic, strong, nullable) NSString        *emailAddress;
+
+
+// This property is now deprecated. Use the -subLocality property on [PKContact -postalAddress] instead
+@property (nonatomic, retain, nullable) NSString        *supplementarySubLocality API_DEPRECATED("Use subLocality and subAdministrativeArea on -postalAddress instead", ios(9.2, 10.3), watchos(3.0, 3.2));
+
+@end
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementAuthorizationController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementAuthorizationController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementAuthorizationController.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementAuthorizationController.h	2020-06-18 00:29:56.000000000 -0400
@@ -0,0 +1,47 @@
+//
+//  PKDisbursementAuthorizationController.h
+//
+//  Copyright © 2019 Apple, Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class PKDisbursementRequest;
+@class PKDisbursementVoucher;
+@class PKDisbursementAuthorizationController;
+
+@protocol PKDisbursementAuthorizationControllerDelegate <NSObject>
+
+@required
+
+// Sent to the delegate when disbursement controller has authorized the disbursement request.
+- (void)disbursementAuthorizationController:(PKDisbursementAuthorizationController *)controller
+        didAuthorizeWithDisbursementVoucher:(PKDisbursementVoucher *)disbursementVoucher API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(tvos, watchos, macos);
+
+
+// Sent to the delegate when disbursement controller is finished. This may occur when
+// the user cancels the request or after the disbursement has been authorized.
+- (void)disbursementAuthorizationControllerDidFinish:(PKDisbursementAuthorizationController *)controller API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(tvos, watchos, macos);
+
+@end
+
+@interface PKDisbursementAuthorizationController : NSObject
+
+// Initializes and returns a newly created controller for the supplied disbursement request.
+- (nullable instancetype)initWithDisbursementRequest:(PKDisbursementRequest *)disbursementRequest
+                                            delegate:(id<PKDisbursementAuthorizationControllerDelegate>)delegate API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(tvos, watchos, macos);
+
+// The controller's delegate.
+@property (nonatomic, weak, readonly) id<PKDisbursementAuthorizationControllerDelegate> delegate API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(tvos, watchos, macos);
+
+// This presents the Apple Pay sheet. If the sheet is presented successfully, success is YES. Otherwise, an error will be returned.
+- (void)authorizeDisbursementWithCompletion:(void(^)(BOOL success, NSError * _Nullable error))completion API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(tvos, watchos, macos);
+
+// Determine whether this user's account supports disbursements.
++ (BOOL)supportsDisbursements API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(tvos, watchos, macos);
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementRequest.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementRequest.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementRequest.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementRequest.h	2020-06-18 00:29:56.000000000 -0400
@@ -0,0 +1,38 @@
+//
+//  PKDisbursementRequest.h
+//
+//  Copyright © 2019 Apple, Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class PKPaymentSummaryItem;
+
+typedef NS_ENUM(NSInteger, PKDisbursementRequestSchedule) {
+    PKDisbursementRequestScheduleOneTime,
+    PKDisbursementRequestScheduleFuture,
+} NS_SWIFT_NAME(PKDisbursementRequest.Schedule);
+
+// PKDisbursementRequest defines an application's request to disburse an amount
+@interface PKDisbursementRequest : NSObject
+
+// An amount is always required. If the disbursement amount is pending, the amount should be zero
+@property (nonatomic, copy) NSDecimalNumber *amount API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(tvos, watchos, macos);
+
+// Currency code for this disbursement. The currency code is required unless the requestType is future
+@property (nonatomic, copy, nullable) NSString *currencyCode API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(tvos, watchos, macos);
+
+// The merchant's ISO country code.
+@property (nonatomic, copy) NSString *countryCode API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(tvos, watchos, macos);
+
+// Specifies if the disbursement is a one time request or a future request
+@property (nonatomic, assign) PKDisbursementRequestSchedule requestSchedule API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(tvos, watchos, macos);
+
+// The summary items are optional. The final amount summary item will be prepopulated by the amount specified above.
+@property (nonatomic, copy, nullable) NSArray<PKPaymentSummaryItem *> *summaryItems API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(tvos, watchos, macos);
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementVoucher.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementVoucher.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementVoucher.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementVoucher.h	2020-06-18 00:29:56.000000000 -0400
@@ -0,0 +1,22 @@
+//
+//  PKDisbursementVoucher.h
+//
+//  Copyright © 2019 Apple, Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+// PKDisbursementVoucher defines information for disbursement
+@interface PKDisbursementVoucher : NSObject
+
+// The data containing information for the disbursement
+@property (nonatomic, copy, readonly) NSData *data API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(tvos, watchos, macos);
+
+// The URL for redeeming the voucher
+@property (nonatomic, copy, readonly) NSURL *redemptionURL API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(tvos, watchos, macos);
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKError.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKError.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKError.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKError.h	2020-06-18 00:29:56.000000000 -0400
@@ -0,0 +1,63 @@
+//
+//  PKError.h
+//  PassKit
+//
+//  Copyright (c) 2011 Apple, Inc. All rights reserved.
+//
+
+#ifndef __PKERROR_H
+#define __PKERROR_H
+
+#import <PassKit/PKConstants.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+// PKPassKitErrorDomain is used for generic errors with PassKit, such as
+// adding or removing passes from the user's pass library. PassKit returns these errors to you.
+extern NSString * const PKPassKitErrorDomain API_AVAILABLE(macos(10.12), ios(6.0), watchos(3.0));
+
+
+typedef NS_ERROR_ENUM(PKPassKitErrorDomain, PKPassKitErrorCode) {
+    PKUnknownError = -1,
+    PKInvalidDataError = 1,
+    PKUnsupportedVersionError,
+    PKInvalidSignature,
+    PKNotEntitledError
+} API_AVAILABLE(macos(10.12), ios(6.0), watchos(3.0));
+
+
+// PKPaymentErrorDomain is used for errors with in-app or web payments.
+// You create your own PKPaymentErrors and return them to indicate problems with a purchase
+extern NSString * const PKPaymentErrorDomain API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0));
+
+typedef NS_ERROR_ENUM(PKPaymentErrorDomain, PKPaymentErrorCode) {
+    PKPaymentUnknownError = -1,                        // there was an unknown error processing the payment. The user should try again.
+    PKPaymentShippingContactInvalidError = 1,          // the user's contact information has an error. Use the PKPaymentErrorKeys in the userInfo to detail the problem.
+    PKPaymentBillingContactInvalidError,               // the user's billing contact information has an error. Use the PKPaymentErrorKeys in the userInfo to detail the problem.
+    PKPaymentShippingAddressUnserviceableError,         // the user's shipping address is otherwise valid but not serviceable. For example, the address is in Canada and you only ship to the United States, or you don't deliver to PO Boxes.
+    
+} API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0));
+
+typedef NSString * PKPaymentErrorKey NS_STRING_ENUM;
+extern PKPaymentErrorKey const PKPaymentErrorContactFieldUserInfoKey  API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0)); // a PKContactField the error relates to. Use with PKPaymentShippingContactInvalidError
+extern PKPaymentErrorKey const PKPaymentErrorPostalAddressUserInfoKey API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0)); // if the error relates to PKContactFieldPostalAddress you may set the specific key here
+
+typedef NS_ENUM(NSInteger, PKAddPaymentPassError) {
+    PKAddPaymentPassErrorUnsupported,
+    PKAddPaymentPassErrorUserCancelled,
+    PKAddPaymentPassErrorSystemCancelled
+} API_AVAILABLE(macos(10.15), ios(9.0), watchos(6.0));
+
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
+NS_ASSUME_NONNULL_END
+#endif // __PKERROR_H
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionAuthorizationProviding.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionAuthorizationProviding.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionAuthorizationProviding.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionAuthorizationProviding.h	2020-06-18 00:29:56.000000000 -0400
@@ -0,0 +1,23 @@
+//
+//  PKIssuerProvisioningExtensionAuthorizationProviding.h
+//  PassKit
+//
+//  Copyright © 2020 Apple, Inc. All rights reserved.
+//
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_ENUM(NSInteger, PKIssuerProvisioningExtensionAuthorizationResult) {
+    PKIssuerProvisioningExtensionAuthorizationResultCanceled,
+    PKIssuerProvisioningExtensionAuthorizationResultAuthorized
+} API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos, macos);
+
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos, macos)
+@protocol PKIssuerProvisioningExtensionAuthorizationProviding <NSObject>
+
+@property (nonatomic, copy, nullable) void(^completionHandler)(PKIssuerProvisioningExtensionAuthorizationResult result);
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionHandler.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionHandler.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionHandler.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionHandler.h	2020-06-18 00:29:56.000000000 -0400
@@ -0,0 +1,35 @@
+//
+//  PKIssuerProvisioningExtensionHandler.h
+//  PassKit
+//
+//  Copyright © 2020 Apple, Inc. All rights reserved.
+//
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class PKIssuerProvisioningExtensionStatus, PKIssuerProvisioningExtensionPassEntry, PKAddPaymentPassRequestConfiguration, PKAddPaymentPassRequest;
+
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos, macos)
+@interface PKIssuerProvisioningExtensionHandler : NSObject
+
+- (void)statusWithCompletion:(void(^)(PKIssuerProvisioningExtensionStatus *status))completion;
+
+- (void)passEntriesWithCompletion:(void(^)(NSArray<PKIssuerProvisioningExtensionPassEntry *> *entries))completion;
+- (void)remotePassEntriesWithCompletion:(void(^)(NSArray<PKIssuerProvisioningExtensionPassEntry *> *entries))completion;
+
+/* Certificates is an array of NSData, each a DER encoded X.509 certificate, with the leaf first and root last.
+ * The continuation handler must be called within 20 seconds or an error will be displayed. 
+ * Subsequent to timeout, the continuation handler is invalid and invocations will be ignored.
+ */
+- (void)generateAddPaymentPassRequestForPassEntryWithIdentifier:(NSString *)identifier
+                                                  configuration:(PKAddPaymentPassRequestConfiguration *)configuration
+                                               certificateChain:(NSArray<NSData *> *)certificates
+                                                          nonce:(NSData *)nonce
+                                                 nonceSignature:(NSData *)nonceSignature
+                                              completionHandler:(void(^)(PKAddPaymentPassRequest * _Nullable request))completion
+  NS_SWIFT_NAME(generateAddPaymentPassRequestForPassEntryWithIdentifier(_:configuration:certificateChain:nonce:nonceSignature:completionHandler:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionPassEntry.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionPassEntry.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionPassEntry.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionPassEntry.h	2020-06-18 00:29:56.000000000 -0400
@@ -0,0 +1,23 @@
+//
+//  PKIssuerProvisioningExtensionPassEntry.h
+//  PassKit
+//
+//  Copyright © 2020 Apple, Inc. All rights reserved.
+//
+#import <Foundation/Foundation.h>
+#import <CoreGraphics/CoreGraphics.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos)
+@interface PKIssuerProvisioningExtensionPassEntry : NSObject
+
+- (nullable instancetype)init NS_UNAVAILABLE;
+
+@property (nonatomic, readonly) NSString *identifier;
+@property (nonatomic, readonly) NSString *title;
+@property (nonatomic, readonly) CGImageRef art NS_RETURNS_INNER_POINTER CF_RETURNS_NOT_RETAINED;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionPaymentPassEntry.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionPaymentPassEntry.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionPaymentPassEntry.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionPaymentPassEntry.h	2020-06-18 00:29:57.000000000 -0400
@@ -0,0 +1,26 @@
+//
+//  PKIssuerProvisioningExtensionPaymentPassEntry.h
+//  PassKit
+//
+//  Copyright © 2020 Apple, Inc. All rights reserved.
+//
+#import <PassKit/PKIssuerProvisioningExtensionPassEntry.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class PKAddPaymentPassRequestConfiguration;
+
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos)
+@interface PKIssuerProvisioningExtensionPaymentPassEntry : PKIssuerProvisioningExtensionPassEntry
+
+- (nullable instancetype)initWithIdentifier:(NSString *)identifier
+                                      title:(NSString *)title
+                                        art:(CGImageRef)art
+                    addRequestConfiguration:(PKAddPaymentPassRequestConfiguration *)configuration NS_DESIGNATED_INITIALIZER
+  NS_SWIFT_NAME(init(identifier:title:art:addRequestConfiguration:));
+
+@property (nonatomic, readonly) PKAddPaymentPassRequestConfiguration *addRequestConfiguration;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionStatus.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionStatus.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionStatus.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionStatus.h	2020-06-18 00:29:56.000000000 -0400
@@ -0,0 +1,22 @@
+//
+//  PKIssuerProvisioningExtensionStatus.h
+//  PassKit
+//
+//  Copyright © 2020 Apple, Inc. All rights reserved.
+//
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos)
+@interface PKIssuerProvisioningExtensionStatus : NSObject
+
+- (instancetype)init NS_DESIGNATED_INITIALIZER;
+
+@property (nonatomic, assign) BOOL requiresAuthentication; // authorization required before passes can be added
+@property (nonatomic, assign) BOOL passEntriesAvailable; // passes will be available to add (at least one)
+@property (nonatomic, assign) BOOL remotePassEntriesAvailable; // passes will be available to add on the remote device (at least one)
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKLabeledValue.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKLabeledValue.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKLabeledValue.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKLabeledValue.h	2020-06-18 00:29:56.000000000 -0400
@@ -0,0 +1,22 @@
+//
+//  PKLabeledValue.h
+//  PassKit
+//
+//  Copyright © 2016 Apple, Inc. All rights reserved.
+//
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.1))
+@interface PKLabeledValue : NSObject
+
+- (instancetype)initWithLabel:(NSString *)label
+                        value:(NSString *)value NS_DESIGNATED_INITIALIZER;
+
+@property (nonatomic, copy, readonly) NSString *label;
+@property (nonatomic, copy, readonly) NSString *value;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKObject.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKObject.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKObject.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKObject.h	2020-06-18 00:29:56.000000000 -0400
@@ -0,0 +1,18 @@
+//
+//  PKObject.h
+//  PassKit
+//
+//  Copyright (c) 2013 Apple, Inc. All rights reserved.
+//
+
+#ifndef __PKOBJECT_H
+#define __PKOBJECT_H
+
+#import <Foundation/Foundation.h>
+#import <PassKit/PKError.h>
+
+@interface PKObject : NSObject
+
+@end
+
+#endif // __PKOBJECT_H
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPass.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPass.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPass.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPass.h	2020-06-18 00:29:56.000000000 -0400
@@ -0,0 +1,62 @@
+//
+//  PKPass.h
+//  PassKit
+//
+//  Copyright (c) 2011 Apple, Inc. All rights reserved.
+//
+
+#ifndef __PKPASS_H
+#define __PKPASS_H
+
+#import <PassKit/PKObject.h>
+
+typedef NS_ENUM(NSUInteger, PKPassType) {
+    PKPassTypeBarcode,
+    PKPassTypeSecureElement API_AVAILABLE(macos(10.16), ios(13.4), watchos(6.2)),
+    PKPassTypePayment API_DEPRECATED("Use PKPassTypeSecureElement instead", macos(10.12, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), watchos(3.0, API_TO_BE_DEPRECATED)) = PKPassTypeSecureElement,
+    
+    PKPassTypeAny = ~(NSUInteger)0
+} API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0));
+
+@class PKPaymentPass;
+@class PKSecureElementPass;
+
+#if TARGET_OS_IPHONE
+@class UIImage;
+#endif
+
+NS_ASSUME_NONNULL_BEGIN
+@interface PKPass : PKObject
+
+- (nullable instancetype)initWithData:(NSData *)data error:(NSError **)error;
+
+@property (nonatomic, assign, readonly) PKPassType           passType API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0));
+@property (nonatomic, readonly, nullable) PKPaymentPass      *paymentPass API_DEPRECATED("Use -[PKPass secureElementPass] instead", macos(10.16, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), watchos(3.0, API_TO_BE_DEPRECATED));
+@property (nonatomic, readonly, nullable) PKSecureElementPass *secureElementPass API_AVAILABLE(macos(10.16), ios(13.4), watchos(6.2));
+
+@property (nonatomic, copy, readonly) NSString               *serialNumber;
+@property (nonatomic, copy, readonly) NSString               *passTypeIdentifier;
+@property (nonatomic, copy, readonly,nullable) NSURL         *webServiceURL;
+@property (nonatomic, copy, readonly,nullable) NSString      *authenticationToken;
+
+#if TARGET_OS_IPHONE
+@property (nonatomic, copy, readonly) UIImage                *icon __WATCHOS_PROHIBITED;
+#endif
+
+@property (nonatomic, copy, readonly) NSString               *localizedName; // e.g. "Boarding Pass"
+@property (nonatomic, copy, readonly) NSString               *localizedDescription; // e.g. "SFO -> LHR"
+@property (nonatomic, copy, readonly) NSString               *organizationName; // e.g. "Great Airways"
+@property (nonatomic, copy, readonly, nullable) NSDate       *relevantDate; // may be useful for sorting
+@property (nonatomic, copy, readonly, nullable) NSDictionary *userInfo API_AVAILABLE(macos(10.16), ios(7.0), watchos(3.0));
+
+@property (nonatomic, copy, readonly, nullable) NSURL *passURL; // open to view pass in Wallet app
+
+@property (nonatomic, assign, readonly, getter=isRemotePass)   BOOL       remotePass API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
+@property (nonatomic, copy, readonly)                          NSString   *deviceName API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
+
+- (nullable id)localizedValueForFieldKey:(NSString *)key; // IBOutlet-like; allows access to field data from pass file format
+
+@end
+NS_ASSUME_NONNULL_END
+
+#endif // __PKPASS_H
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPassLibrary.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPassLibrary.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPassLibrary.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPassLibrary.h	2020-06-18 00:29:56.000000000 -0400
@@ -0,0 +1,123 @@
+//
+//  PKPassLibrary.h
+//  PassKit
+//
+//  Copyright (c) 2011 Apple, Inc. All rights reserved.
+//
+//  Threading contract: no concurrent usage.
+
+#import <Foundation/Foundation.h>
+#import <PassKit/PKPass.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_ENUM(NSInteger, PKPassLibraryAddPassesStatus) {
+    PKPassLibraryDidAddPasses,
+    PKPassLibraryShouldReviewPasses,
+    PKPassLibraryDidCancelAddPasses,
+} API_AVAILABLE(macos(10.13), ios(7.0), watchos(3.0));
+
+
+typedef NS_ENUM(NSUInteger, PKAutomaticPassPresentationSuppressionResult) {
+    PKAutomaticPassPresentationSuppressionResultNotSupported = 0,   // Suppression is not supported for this device
+    PKAutomaticPassPresentationSuppressionResultAlreadyPresenting,  // Passes are already being presented and cannot be suppressed
+    PKAutomaticPassPresentationSuppressionResultDenied,             // Suppression was denied due to lack of entitlement
+    PKAutomaticPassPresentationSuppressionResultCancelled,          // Suppression was cancelled before the response handler was fired
+    PKAutomaticPassPresentationSuppressionResultSuccess             // Suppression of automatic pass presentation was successful
+} __WATCHOS_PROHIBITED API_AVAILABLE(macos(10.13), ios(9.0));
+
+typedef NSUInteger PKSuppressionRequestToken;
+
+API_AVAILABLE(macos(10.12), ios(6.0), watchos(3.0))
+@interface PKPassLibrary : NSObject
+
+// The library is not available on iPad in 6.0.
++ (BOOL)isPassLibraryAvailable API_AVAILABLE(macos(10.12), ios(6.0), watchos(3.0));
+
+// These methods may be used to temporarily disable the automatic presentation of passes when a device encounters a contactless field.
+// Use of these methods require an entitlement. Otherwise, requesting will always return a PKAutomaticPassPresentationSuppressionResultDenied as the result.
++ (PKSuppressionRequestToken)requestAutomaticPassPresentationSuppressionWithResponseHandler:(void(^)(PKAutomaticPassPresentationSuppressionResult result))responseHandler API_AVAILABLE(ios(9.0)) __WATCHOS_PROHIBITED NS_EXTENSION_UNAVAILABLE("Not available to extensions");
++ (void)endAutomaticPassPresentationSuppressionWithRequestToken:(PKSuppressionRequestToken)requestToken API_AVAILABLE(ios(9.0)) __WATCHOS_PROHIBITED NS_EXTENSION_UNAVAILABLE("Not available to extensions");
++ (BOOL)isSuppressingAutomaticPassPresentation API_AVAILABLE(ios(9.0)) __WATCHOS_PROHIBITED NS_EXTENSION_UNAVAILABLE("Not available to extensions");
+
+// If device supports adding payment passes, this method will return YES. Otherwise, NO will be returned.
++ (BOOL)isPaymentPassActivationAvailable API_DEPRECATED("Use -[PKPassLibrary isPaymentPassActivationAvailable] instead", ios(8.0, 9.0));
+
+// If this pass library supports activating payment passes, this method will return YES. Otherwise, NO will be returned.
+- (BOOL)isPaymentPassActivationAvailable API_DEPRECATED("Use -[PKPassLibrary isSecureElementPassActivationAvailable] instead", ios(9.0, API_TO_BE_DEPRECATED));
+
+@property (nonatomic, assign, readonly, getter=isSecureElementPassActivationAvailable) BOOL secureElementPassActivationAvailable API_AVAILABLE(ios(13.4));
+
+// These return only local passes the process is entitled to access.
+- (NSArray<PKPass *> *)passes;
+- (nullable PKPass *)passWithPassTypeIdentifier:(NSString *)identifier serialNumber:(NSString *)serialNumber;
+- (NSArray<PKPass *> *)passesOfType:(PKPassType)passType API_AVAILABLE(macos(10.12), ios(8.0), watchos(3.0));
+
+// This returns the remote payment passes from attached devices
+- (NSArray<PKPaymentPass *> *)remotePaymentPasses API_DEPRECATED("Use -[PKPassLibrary remoteSecureElementPasses] instead", ios(9.0, API_TO_BE_DEPRECATED));
+
+@property (nonatomic, copy, readonly) NSArray<PKSecureElementPass *> *remoteSecureElementPasses API_AVAILABLE(ios(13.4));
+
+- (void)removePass:(PKPass *)pass;
+
+// This returns YES even if the process is not entitled to access the pass in the library.  An app like Mail is not entitled to get
+// pass from the library, but it should avoid presenting UI for adding an email attachment pass that is already in the library.
+- (BOOL)containsPass:(PKPass *)pass;
+
+// This will fail if a pass with matching identifier and serial number is not already present in the library, or if the process
+// is not entitled to access the pass. To add a completely new pass, use PKAddPassesViewController.
+- (BOOL)replacePassWithPass:(PKPass *)pass;
+
+// The user will be prompted to grant permission for the calling process to add passes to the Pass Library. The user may respond
+// by allowing the passes to be added, or requesting to review the passes. The selection will be returned in the completionHandler
+// as a PKPassLibraryAddPassesStatus. If PKPassLibraryPassesPresentReview is returned, you must present a PKAddPassesViewController
+// initialized with the passes so that the user may review and add the passes manually. The completion handler for this method is
+// called on an arbitrary queue - dispatch to the main queue if you're presenting UI.
+- (void)addPasses:(NSArray<PKPass *> *)passes withCompletionHandler:(nullable void(^)(PKPassLibraryAddPassesStatus status))completion API_AVAILABLE(macos(10.12), ios(7.0), watchos(3.0));
+
+// Opens the card setup flow (in Wallet on iPhone, Settings on iPad). Use this to direct a user to card setup directly from your app.
+- (void)openPaymentSetup API_AVAILABLE(macos(10.12), ios(8.3)) __WATCHOS_PROHIBITED;
+
+// Presents the pass for use above the current application. The pass must already be in the pass library for this to have effect.
+- (void)presentPaymentPass:(PKPaymentPass *)pass API_DEPRECATED("Use -[PKPassLibrary presentSecureElementPass:] instead", ios(10.0, API_TO_BE_DEPRECATED)) __WATCHOS_PROHIBITED;
+- (void)presentSecureElementPass:(PKSecureElementPass *)pass API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(watchos);
+
+
+// Returns YES if either the current device or an attached device both supports adding payment passes and does not already contain
+// a payment pass with the supplied primary account identifier.
+- (BOOL)canAddPaymentPassWithPrimaryAccountIdentifier:(NSString *)primaryAccountIdentifier API_DEPRECATED("Use -[PKPassLibrary canAddSecureElementPassWithPrimaryAccountIdentifier] instead", ios(9.0, API_TO_BE_DEPRECATED));
+- (BOOL)canAddSecureElementPassWithPrimaryAccountIdentifier:(NSString *)primaryAccountIdentifier NS_SWIFT_NAME(canAddSecureElementPass(primaryAccountIdentifier:)) API_AVAILABLE(ios(13.4));
+
+// If the library can add Felica passes, this method will return YES. Otherwise, NO will be returned.
+- (BOOL)canAddFelicaPass API_AVAILABLE(ios(10.1), watchos(3.1));
+
+// These methods may be utilized to activate a payment pass that is provisioned but currently in the inactive state, by providing
+// either a cryptographic OTP, or an activation code.
+- (void)activatePaymentPass:(PKPaymentPass *)paymentPass withActivationData:(NSData *)activationData completion:(nullable void(^)(BOOL success, NSError *error))completion API_DEPRECATED("Use activateSecureElementPass:withActivationData:completion: instead", ios(8.0, API_TO_BE_DEPRECATED));
+- (void)activatePaymentPass:(PKPaymentPass *)paymentPass withActivationCode:(NSString *)activationCode completion:(nullable void(^)(BOOL success, NSError *error))completion API_DEPRECATED("Use activatePaymentPass:withActivationData:completion: instead", ios(8.0, 9.0)) __WATCHOS_PROHIBITED;
+- (void)activateSecureElementPass:(PKSecureElementPass *)secureElementPass withActivationData:(NSData *)activationData completion:(nullable void(^)(BOOL success, NSError * _Nullable error))completion NS_SWIFT_NAME(activate(_:activationData:completion:)) API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(watchos);
+
+// Sign a payload using the pass
+- (void)signData:(NSData *)signData withSecureElementPass:(PKSecureElementPass *)secureElementPass completion:(void(^)(NSData * _Nullable signedData, NSData * _Nullable signature, NSError * _Nullable error))completion NS_SWIFT_NAME(sign(_:using:completion:)) API_AVAILABLE(ios(13.4), watchos(6.2));
+@end
+
+// This notification is issued by a library instance, with that instance as the sender.  If there are no instantiated library objects,
+// no notifications. There are no guarantees about what thread or queue these come in on.
+typedef NSString * PKPassLibraryNotificationName NS_EXTENSIBLE_STRING_ENUM;
+extern PKPassLibraryNotificationName const PKPassLibraryDidChangeNotification API_AVAILABLE(macos(10.12), ios(6.0), watchos(3.0));
+extern PKPassLibraryNotificationName const PKPassLibraryRemotePaymentPassesDidChangeNotification API_AVAILABLE(macos(10.12), ios(9.0), watchos(3.0));
+
+// Entries in user info dictionary for PKPassLibraryDidChangeNotification.
+// - PKPassLibraryAddedPassesUserInfoKey is the key for an array of passes
+// - PKPassLibraryReplacementPassesUserInfoKey is the key for an array of passes
+// - PKPassLibraryRemovedPassInfosUserInfoKey is the key for an array of dictionaries, each of which has keys
+//   PKPassLibraryPassTypeIdentifierUserInfoKey and PKPassLibrarySerialNumberUserInfoKey mapping to strings.
+typedef NSString * PKPassLibraryNotificationKey NS_STRING_ENUM;
+extern PKPassLibraryNotificationKey const PKPassLibraryAddedPassesUserInfoKey API_AVAILABLE(macos(10.12), ios(6.0), watchos(3.0));
+extern PKPassLibraryNotificationKey const PKPassLibraryReplacementPassesUserInfoKey API_AVAILABLE(macos(10.12), ios(6.0), watchos(3.0));
+extern PKPassLibraryNotificationKey const PKPassLibraryRemovedPassInfosUserInfoKey API_AVAILABLE(macos(10.12), ios(6.0), watchos(3.0));
+
+extern PKPassLibraryNotificationKey const PKPassLibraryPassTypeIdentifierUserInfoKey API_AVAILABLE(macos(10.12), ios(6.0), watchos(3.0));
+extern PKPassLibraryNotificationKey const PKPassLibrarySerialNumberUserInfoKey API_AVAILABLE(macos(10.12), ios(6.0), watchos(3.0));
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPayment.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPayment.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPayment.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPayment.h	2020-06-18 00:29:56.000000000 -0400
@@ -0,0 +1,52 @@
+//
+//  PKPayment.h
+//
+//  Copyright (c) 2014 Apple, Inc. All rights reserved.
+//
+
+#import <TargetConditionals.h>
+
+#if TARGET_OS_IOS && !TARGET_OS_MACCATALYST
+#import <AddressBook/ABRecord.h>
+#endif // TARGET_OS_IOS && !TARGET_OS_MACCATALYST
+#import <PassKit/PKPaymentToken.h>
+
+@class PKShippingMethod;
+@class PKContact;
+
+// PKPayment represents the result of a payment request.  Successful payments
+// have a PKPaymentToken which contains a payment credential encrypted to the merchant
+// identifier specified in the request, and when requested, the user's shipping address
+// and chosen shipping method.
+API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0))
+@interface PKPayment : NSObject
+
+// A PKPaymentToken which contains an encrypted payment credential.
+@property (nonatomic, strong, readonly, nonnull) PKPaymentToken *token;
+
+// The full billing address that the user selected for this transaction.  Fields are
+// constrained to those specified in the requiredBillingAddressFields property of the original
+// PKPaymentRequest object.  This property is only set when the application has set
+// the requiredBillingAddressFields property of the PKPaymentRequest.
+@property (nonatomic, strong, readonly, nullable) PKContact *billingContact API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
+
+#if TARGET_OS_IOS && !TARGET_OS_MACCATALYST
+@property (nonatomic, assign, readonly, nullable) ABRecordRef billingAddress API_DEPRECATED("Use billingContact instead", ios(8.0, 9.0)) __WATCHOS_PROHIBITED;
+#endif // TARGET_OS_IOS && !TARGET_OS_MACCATALYST
+
+// The full shipping address that the user selected for this transaction.  Fields are
+// constrained to those specified in the requiredShippingAddressFields property of the original
+// PKPaymentRequest object.  This property is only set when the application has set
+// the requiredShippingAddressFields property of the PKPaymentRequest.
+@property (nonatomic, strong, readonly, nullable) PKContact *shippingContact API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
+
+#if TARGET_OS_IOS && !TARGET_OS_MACCATALYST
+@property (nonatomic, assign, readonly, nullable) ABRecordRef shippingAddress API_DEPRECATED("Use shippingContact instead", ios(8.0, 9.0)) __WATCHOS_PROHIBITED;
+#endif // TARGET_OS_IOS && !TARGET_OS_MACCATALYST
+
+// The shipping method that the user chose.  This property is only set when the
+// application has set the shippingMethods property of the PKPaymentRequest.
+@property (nonatomic, strong, readonly, nullable) PKShippingMethod *shippingMethod;
+
+@end
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationController.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationController.h	2020-06-18 00:36:20.000000000 -0400
@@ -0,0 +1,170 @@
+//
+//  PKPaymentAuthorizationController.h
+//  PassKit
+//
+//  Copyright © 2015 Apple, Inc. All rights reserved.
+//
+
+#import <TargetConditionals.h>
+
+#if TARGET_OS_OSX || TARGET_OS_IPHONE
+
+#import <PassKit/PKConstants.h>
+#import <PassKit/PKPaymentRequest.h>
+
+#if TARGET_OS_IPHONE
+@class UIWindow;
+#else // TARGET_OS_OSX
+@class NSWindow;
+#endif
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class PKPayment;
+@class PKContact;
+@class PKPaymentMethod;
+@class PKShippingMethod;
+@class PKPaymentSummaryItem;
+@class PKPaymentAuthorizationResult;
+@class PKPaymentAuthorizationController;
+@class PKPaymentRequestPaymentMethodUpdate;
+@class PKPaymentRequestShippingMethodUpdate;
+@class PKPaymentRequestShippingContactUpdate;
+@class PKPaymentRequestMerchantSessionUpdate;
+
+@protocol PKPaymentAuthorizationControllerDelegate <NSObject>
+
+@required
+
+// Sent to the delegate when payment authorization is finished.  This may occur when
+// the user cancels the request, or after the PKPaymentAuthorizationStatus parameter of the
+// paymentAuthorizationController:didAuthorizePayment:completion: has been shown to the user.
+//
+// The delegate is responsible for dismissing and releasing the controller in this method.
+- (void)paymentAuthorizationControllerDidFinish:(PKPaymentAuthorizationController *)controller;
+
+@optional
+
+// Sent to the delegate after the user has acted on the payment request.  The application
+// should inspect the payment to determine whether the payment request was authorized.
+//
+// If the application requested a shipping contact then the full contact is now part of the payment.
+//
+// The delegate must call completion with an appropriate authorization status, as may be determined
+// by submitting the payment credential to a processing gateway for payment authorization.
+- (void)paymentAuthorizationController:(PKPaymentAuthorizationController *)controller
+                   didAuthorizePayment:(PKPayment *)payment
+                               handler:(void (^)(PKPaymentAuthorizationResult *result))completion API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+
+- (void)paymentAuthorizationController:(PKPaymentAuthorizationController *)controller
+                   didAuthorizePayment:(PKPayment *)payment
+                            completion:(void (^)(PKPaymentAuthorizationStatus status))completion API_DEPRECATED("Use paymentAuthorizationController:didAuthorizePayment:handler: instead to provide more granular errors", ios(10.0, 11.0), watchos(3.0, 4.0));
+
+// Sent to the delegate before the payment is authorized, but after the user has authenticated using
+// the side button. Optional.
+- (void)paymentAuthorizationControllerWillAuthorizePayment:(PKPaymentAuthorizationController *)controller;
+
+- (void)paymentAuthorizationController:(PKPaymentAuthorizationController *)controller
+       didRequestMerchantSessionUpdate:(void (^)(PKPaymentRequestMerchantSessionUpdate *update))handler API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0));
+
+// Sent when the user has selected a new shipping method.  The delegate should determine
+// shipping costs based on the shipping method and either the shipping address contact in the original
+// PKPaymentRequest or the contact provided by the last call to paymentAuthorizationController:
+// didSelectShippingContact:completion:.
+//
+// The delegate must invoke the completion block with an updated array of PKPaymentSummaryItem objects.
+//
+// The delegate will receive no further callbacks except paymentAuthorizationControllerDidFinish:
+// until it has invoked the completion block.
+- (void)paymentAuthorizationController:(PKPaymentAuthorizationController *)controller
+               didSelectShippingMethod:(PKShippingMethod *)shippingMethod
+                               handler:(void (^)(PKPaymentRequestShippingMethodUpdate *requestUpdate))completion API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+
+- (void)paymentAuthorizationController:(PKPaymentAuthorizationController *)controller
+              didSelectShippingContact:(PKContact *)contact
+                               handler:(void (^)(PKPaymentRequestShippingContactUpdate *requestUpdate))completion API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+
+
+// Sent when the user has selected a new payment card.  Use this delegate callback if you need to
+// update the summary items in response to the card type changing (for example, applying credit card surcharges)
+//
+// The delegate will receive no further callbacks except paymentAuthorizationControllerDidFinish:
+// until it has invoked the completion block.
+
+- (void)paymentAuthorizationController:(PKPaymentAuthorizationController *)controller
+                didSelectPaymentMethod:(PKPaymentMethod *)paymentMethod
+                               handler:(void (^)(PKPaymentRequestPaymentMethodUpdate *requestUpdate))completion API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+
+// These delegate methods are deprecated and have been replaced with new callbacks that allow more granular
+// and comprehensive errors to be surfaced to users
+- (void)paymentAuthorizationController:(PKPaymentAuthorizationController *)controller
+               didSelectShippingMethod:(PKShippingMethod *)shippingMethod
+                            completion:(void (^)(PKPaymentAuthorizationStatus status, NSArray<PKPaymentSummaryItem *> *summaryItems))completion API_DEPRECATED("Use paymentAuthorizationController:didSelectShippingMethod:handler: instead to provide more granular errors", ios(10.0, 11.0), watchos(3.0, 4.0));
+
+- (void)paymentAuthorizationController:(PKPaymentAuthorizationController *)controller
+              didSelectShippingContact:(PKContact *)contact
+                            completion:(void (^)(PKPaymentAuthorizationStatus status, NSArray<PKShippingMethod *> *shippingMethods,
+                                                 NSArray<PKPaymentSummaryItem *> *summaryItems))completion API_DEPRECATED("Use paymentAuthorizationController:didSelectShippingContact:handler: instead to provide more granular errors", ios(10.0, 11.0), watchos(3.0, 4.0));
+
+- (void)paymentAuthorizationController:(PKPaymentAuthorizationController *)controller
+                didSelectPaymentMethod:(PKPaymentMethod *)paymentMethod
+                            completion:(void (^)(NSArray<PKPaymentSummaryItem *> *summaryItems))completion API_DEPRECATED("Use paymentAuthorizationController:didSelectPaymentMethod:handler: instead to provide more granular errors", ios(10.0, 11.0), watchos(3.0, 4.0));
+
+#if TARGET_OS_OSX || TARGET_OS_MACCATALYST
+@required
+#endif // TARGET_OS_OSX || TARGET_OS_MACCATALYST
+
+#if TARGET_OS_OSX
+
+- (nullable NSWindow *)presentationWindowForPaymentAuthorizationController:(PKPaymentAuthorizationController *)controller API_AVAILABLE(macos(10.16));
+
+#else // TARGET_OS_IPHONE
+
+- (nullable UIWindow *)presentationWindowForPaymentAuthorizationController:(PKPaymentAuthorizationController *)controller API_AVAILABLE(ios(14.0), watchos(7.0));
+
+#endif
+
+@end
+
+// PKPaymentAuthorizationController prompts the user to authorize a PKPaymentRequest, funding the
+// payment amount with a valid payment card.
+API_AVAILABLE(macos(10.16), ios(10.0), watchos(3.0))
+@interface PKPaymentAuthorizationController : NSObject
+
+// Determine whether this device can process payment requests.
+// YES if the device is generally capable of making in-app payments.
+// NO if the device cannot make in-app payments or if the user is restricted from authorizing payments.
++ (BOOL)canMakePayments;
+
+// Determine whether this device can process payment requests using specific payment network brands.
+// Your application should confirm that the user can make payments before attempting to authorize a payment.
+// Your application may also want to alter its appearance or behavior when the user is not allowed
+// to make payments.
+// YES if the user can authorize payments on this device using one of the payment networks supported
+// by the merchant.
+// NO if the user cannot authorize payments on these networks or if the user is restricted from
+// authorizing payments.
++ (BOOL)canMakePaymentsUsingNetworks:(NSArray<PKPaymentNetwork> *)supportedNetworks;
+
+// Determine whether this device can process payments using the specified networks and capabilities bitmask
+// See +canMakePaymentsUsingNetworks:
++ (BOOL)canMakePaymentsUsingNetworks:(NSArray<PKPaymentNetwork> *)supportedNetworks capabilities:(PKMerchantCapability)capabilties;
+
+// The controller's delegate.
+@property (nonatomic, weak, nullable) id<PKPaymentAuthorizationControllerDelegate> delegate;
+
+// Initialize the controller with a payment request.
+- (instancetype)initWithPaymentRequest:(PKPaymentRequest *)request NS_DESIGNATED_INITIALIZER;
+
+// Presents the Apple Pay UI modally over your app. You are responsible for dismissal
+- (void)presentWithCompletion:(nullable void(^)(BOOL success))completion;
+
+// Dismisses the Apple Pay UI. Call this when you receive the paymentAuthorizationControllerDidFinish delegate
+// callback, or otherwise wish a dismissal to occur
+- (void)dismissWithCompletion:(nullable void(^)(void))completion;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif // TARGET_OS_IPHONE
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationViewController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationViewController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationViewController.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationViewController.h	2020-06-18 00:29:56.000000000 -0400
@@ -0,0 +1,78 @@
+//
+//  PKPaymentAuthorizationViewController.h
+//  PassKit
+//
+//  Copyright (c) 2014 Apple, Inc. All rights reserved.
+//
+
+#import <TargetConditionals.h>
+
+#if !TARGET_OS_WATCH && !TARGET_OS_TV
+
+#if TARGET_OS_IPHONE
+#import <UIKit/UIKit.h>
+#if !TARGET_OS_MACCATALYST
+#import <AddressBook/ABRecord.h>
+#endif
+#else
+#import <AppKit/AppKit.h>
+#endif
+
+#import <PassKit/PKConstants.h>
+#import <PassKit/PKPaymentRequest.h>
+#import <PassKit/PKPaymentAuthorizationViewControllerDelegate.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class PKPayment;
+@class PKContact;
+@class PKPaymentMethod;
+@class PKShippingMethod;
+@class PKPaymentSummaryItem;
+@class PKPaymentAuthorizationResult;
+@class PKPaymentRequestPaymentMethodUpdate;
+@class PKPaymentRequestShippingMethodUpdate;
+@class PKPaymentRequestShippingContactUpdate;
+
+// PKPaymentAuthorizationViewController prompts the user to authorize a PKPaymentRequest, funding the
+// payment amount with a valid payment card.
+#if TARGET_OS_IPHONE
+API_AVAILABLE(ios(8.0))
+@interface PKPaymentAuthorizationViewController : UIViewController
+#else
+NS_CLASS_AVAILABLE_MAC(10_16)
+@interface PKPaymentAuthorizationViewController : NSViewController
+#endif
+
+// Determine whether this device can process payment requests.
+// YES if the device is generally capable of making in-app payments.
+// NO if the device cannot make in-app payments or if the user is restricted from authorizing payments.
++ (BOOL)canMakePayments;
+
+// Determine whether this device can process payment requests using specific payment network brands.
+// Your application should confirm that the user can make payments before attempting to authorize a payment.
+// Your application may also want to alter its appearance or behavior when the user is not allowed
+// to make payments.
+// YES if the user can authorize payments on this device using one of the payment networks supported
+// by the merchant.
+// NO if the user cannot authorize payments on these networks or if the user is restricted from
+// authorizing payments.
++ (BOOL)canMakePaymentsUsingNetworks:(NSArray<PKPaymentNetwork> *)supportedNetworks;
+
+// Determine whether this device can process payments using the specified networks and capabilities bitmask
+// See -canMakePaymentsUsingNetworks:
++ (BOOL)canMakePaymentsUsingNetworks:(NSArray<PKPaymentNetwork> *)supportedNetworks capabilities:(PKMerchantCapability)capabilties API_AVAILABLE(macos(10.16), ios(9.0));
+
+// The view controller's delegate.
+@property (nonatomic, weak, nullable) id<PKPaymentAuthorizationViewControllerDelegate> delegate;
+
+// Initializes and returns a newly created view controller for the supplied payment.
+// It is your responsibility to present and dismiss the view controller using the
+// appropriate means for the given device idiom.
+- (nullable instancetype)initWithPaymentRequest:(PKPaymentRequest *)request NS_DESIGNATED_INITIALIZER;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationViewControllerDelegate.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationViewControllerDelegate.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationViewControllerDelegate.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationViewControllerDelegate.h	2020-06-18 10:42:44.000000000 -0400
@@ -0,0 +1,131 @@
+//
+//  PKPaymentAuthorizationViewControllerDelegate.h
+//  PassKit
+//
+//  Copyright (c) 2020 Apple, Inc. All rights reserved.
+//
+
+#import <TargetConditionals.h>
+
+#if !TARGET_OS_WATCH && !TARGET_OS_TV
+
+#if TARGET_OS_IPHONE
+#if !TARGET_OS_MACCATALYST
+#import <AddressBook/ABRecord.h>
+#endif
+#endif
+
+#import <PassKit/PKConstants.h>
+#import <PassKit/PKPaymentRequest.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class PKPayment;
+@class PKContact;
+@class PKPaymentMethod;
+@class PKShippingMethod;
+@class PKPaymentSummaryItem;
+@class PKPaymentAuthorizationResult;
+@class PKPaymentRequestPaymentMethodUpdate;
+@class PKPaymentAuthorizationViewController;
+@class PKPaymentRequestShippingMethodUpdate;
+@class PKPaymentRequestShippingContactUpdate;
+@class PKPaymentAuthorizationViewController;
+@class PKPaymentRequestMerchantSessionUpdate;
+
+@protocol PKPaymentAuthorizationViewControllerDelegate <NSObject>
+
+@required
+
+// Sent to the delegate when payment authorization is finished.  This may occur when
+// the user cancels the request, or after the PKPaymentAuthorizationStatus parameter of the
+// paymentAuthorizationViewController:didAuthorizePayment:completion: has been shown to the user.
+//
+// The delegate is responsible for dismissing the view controller in this method.
+- (void)paymentAuthorizationViewControllerDidFinish:(PKPaymentAuthorizationViewController *)controller;
+
+@optional
+
+// Sent to the delegate after the user has acted on the payment request.  The application
+// should inspect the payment to determine whether the payment request was authorized.
+//
+// If the application requested a shipping address then the full addresses is now part of the payment.
+//
+// The delegate must call completion with an appropriate authorization status, as may be determined
+// by submitting the payment credential to a processing gateway for payment authorization.
+- (void)paymentAuthorizationViewController:(PKPaymentAuthorizationViewController *)controller
+                       didAuthorizePayment:(PKPayment *)payment
+                                   handler:(void (^)(PKPaymentAuthorizationResult *result))completion API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+
+// Sent to the delegate before the payment is authorized, but after the user has authenticated using
+// passcode or Touch ID. Optional.
+- (void)paymentAuthorizationViewControllerWillAuthorizePayment:(PKPaymentAuthorizationViewController *)controller API_AVAILABLE(macos(10.16), ios(8.3), watchos(3.0));
+
+
+- (void)paymentAuthorizationViewController:(PKPaymentAuthorizationViewController *)controller
+           didRequestMerchantSessionUpdate:(void (^)(PKPaymentRequestMerchantSessionUpdate *update))handler API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0));
+
+// Sent when the user has selected a new shipping method.  The delegate should determine
+// shipping costs based on the shipping method and either the shipping address supplied in the original
+// PKPaymentRequest or the address fragment provided by the last call to paymentAuthorizationViewController:
+// didSelectShippingAddress:completion:.
+//
+// The delegate must invoke the completion block with an updated array of PKPaymentSummaryItem objects.
+//
+// The delegate will receive no further callbacks except paymentAuthorizationViewControllerDidFinish:
+// until it has invoked the completion block.
+- (void)paymentAuthorizationViewController:(PKPaymentAuthorizationViewController *)controller
+                   didSelectShippingMethod:(PKShippingMethod *)shippingMethod
+                                   handler:(void (^)(PKPaymentRequestShippingMethodUpdate *update))completion API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+
+// Sent when the user has selected a new shipping address.  The delegate should inspect the
+// address and must invoke the completion block with an updated array of PKPaymentSummaryItem objects.
+//
+// The delegate will receive no further callbacks except paymentAuthorizationViewControllerDidFinish:
+// until it has invoked the completion block.
+
+- (void)paymentAuthorizationViewController:(PKPaymentAuthorizationViewController *)controller
+                  didSelectShippingContact:(PKContact *)contact
+                                   handler:(void (^)(PKPaymentRequestShippingContactUpdate *update))completion API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+
+// Sent when the user has selected a new payment card.  Use this delegate callback if you need to
+// update the summary items in response to the card type changing (for example, applying credit card surcharges)
+//
+// The delegate will receive no further callbacks except paymentAuthorizationViewControllerDidFinish:
+// until it has invoked the completion block.
+
+- (void)paymentAuthorizationViewController:(PKPaymentAuthorizationViewController *)controller
+                    didSelectPaymentMethod:(PKPaymentMethod *)paymentMethod
+                                   handler:(void (^)(PKPaymentRequestPaymentMethodUpdate *update))completion API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+
+// Deprecated delegate methods
+// These methods are deprecated. Please migrate away from them to their replacements.
+- (void)paymentAuthorizationViewController:(PKPaymentAuthorizationViewController *)controller
+                       didAuthorizePayment:(PKPayment *)payment
+                                completion:(void (^)(PKPaymentAuthorizationStatus status))completion API_DEPRECATED("Use paymentAuthorizationViewController:didAuthorizePayment:handler: instead to provide more granular errors", ios(8.0, 11.0));
+
+- (void)paymentAuthorizationViewController:(PKPaymentAuthorizationViewController *)controller
+                   didSelectShippingMethod:(PKShippingMethod *)shippingMethod
+                                completion:(void (^)(PKPaymentAuthorizationStatus status, NSArray<PKPaymentSummaryItem *> *summaryItems))completion API_DEPRECATED("Use paymentAuthorizationViewController:didSelectShippingMethod:handler: instead to provide more granular errors", ios(8.0, 11.0));
+
+#if !TARGET_OS_MACCATALYST && !TARGET_OS_OSX
+- (void)paymentAuthorizationViewController:(PKPaymentAuthorizationViewController *)controller
+                  didSelectShippingAddress:(ABRecordRef)address
+                                completion:(void (^)(PKPaymentAuthorizationStatus status, NSArray<PKShippingMethod *> *shippingMethods,
+                                                     NSArray<PKPaymentSummaryItem *> *summaryItems))completion API_DEPRECATED("ABRecordRef has been deprecated. Please migrate away from this delegate callback as soon as possible.", ios(8.0, 9.0));
+#endif
+
+- (void)paymentAuthorizationViewController:(PKPaymentAuthorizationViewController *)controller
+                  didSelectShippingContact:(PKContact *)contact
+                                completion:(void (^)(PKPaymentAuthorizationStatus status, NSArray<PKShippingMethod *> *shippingMethods,
+                                                     NSArray<PKPaymentSummaryItem *> *summaryItems))completion API_DEPRECATED("Use paymentAuthorizationViewController:didSelectShippingContact:handler: instead to provide more granular errors", ios(9.0, 11.0));
+
+- (void)paymentAuthorizationViewController:(PKPaymentAuthorizationViewController *)controller
+                    didSelectPaymentMethod:(PKPaymentMethod *)paymentMethod
+                                completion:(void (^)(NSArray<PKPaymentSummaryItem *> *summaryItems))completion API_DEPRECATED("Use paymentAuthorizationViewController:didSelectPaymentMethod:handler: instead to provide more granular errors", ios(9.0, 11.0));
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentButton.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentButton.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentButton.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentButton.h	2020-06-18 00:29:56.000000000 -0400
@@ -0,0 +1,37 @@
+//
+//  PKPaymentButton.h
+//
+//  Copyright © 2014 Apple, Inc. All rights reserved.
+//
+
+#import <TargetConditionals.h>
+
+#if TARGET_OS_IPHONE
+#import <UIKit/UIKit.h>
+#else
+#import <AppKit/AppKit.h>
+#endif
+
+#import <PassKit/PKConstants.h>
+NS_ASSUME_NONNULL_BEGIN
+
+// PKPaymentButton vends a number of Apple Pay related buttons for use inside of your app
+// These buttons can be used to prompt the user to pay with Apple Pay, or set up cards for payment
+// Refer to the Apple Pay developer documentation for more information on how to use this class
+API_AVAILABLE(macos(10.16), ios(8.3))
+
+#if TARGET_OS_IPHONE
+@interface PKPaymentButton : UIButton
+#else
+@interface PKPaymentButton : NSButton
+#endif
+
++ (instancetype)buttonWithType:(PKPaymentButtonType)buttonType style:(PKPaymentButtonStyle)buttonStyle;
+
+- (instancetype)initWithPaymentButtonType:(PKPaymentButtonType)type paymentButtonStyle:(PKPaymentButtonStyle)style API_AVAILABLE(macos(10.16), ios(9.0)) NS_DESIGNATED_INITIALIZER;
+
+@property (nonatomic, assign) CGFloat cornerRadius API_AVAILABLE(macos(10.16), ios(12.0));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentInformationEventExtension.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentInformationEventExtension.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentInformationEventExtension.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentInformationEventExtension.h	2020-06-18 00:29:56.000000000 -0400
@@ -0,0 +1,35 @@
+//
+//  PKPaymentInformationEventExtension.h
+//  PassKit
+//
+//  Copyright © 2020 Apple, Inc. All rights reserved.
+//
+
+#import <PassKit/PKBarcodeEventMetadataRequest.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef void (^PKInformationRequestCompletionBlock)(PKBarcodeEventMetadataResponse *);
+typedef void (^PKSignatureRequestCompletionBlock)(PKBarcodeEventSignatureResponse *);
+
+API_AVAILABLE(ios(14.0), watchos(7.0))
+@interface PKPaymentInformationEventExtension : NSObject
+
+@end
+
+@protocol PKPaymentInformationRequestHandling
+@required
+
+- (void)handleInformationRequest:(PKBarcodeEventMetadataRequest *)infoRequest
+                      completion:(PKInformationRequestCompletionBlock)completion;
+
+- (void)handleSignatureRequest:(PKBarcodeEventSignatureRequest *)signatureRequest
+                    completion:(PKSignatureRequestCompletionBlock)completion;
+
+- (void)handleConfigurationRequest:(PKBarcodeEventConfigurationRequest *)configurationRequest
+                        completion:(void (^)(void))completion;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentMerchantSession.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentMerchantSession.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentMerchantSession.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentMerchantSession.h	2020-06-18 00:29:56.000000000 -0400
@@ -0,0 +1,23 @@
+//
+//  PKPaymentMerchantSession.h
+//
+//  Copyright © 2020 Apple, Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#ifndef __PKPAYMENTMERCHANTSESSION_H__
+#define __PKPAYMENTMERCHANTSESSION_H__
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0))
+@interface PKPaymentMerchantSession : NSObject
+
+- (instancetype)initWithDictionary:(NSDictionary *)dictionary;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif // __PKPAYMENTMERCHANTSESSION_H__
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentMethod.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentMethod.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentMethod.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentMethod.h	2020-06-18 00:29:56.000000000 -0400
@@ -0,0 +1,52 @@
+//
+//  PKPaymentMethod.h
+//
+//  Copyright © 2015 Apple, Inc. All rights reserved.
+//
+
+#ifndef __PKPAYMENTMETHOD_H
+#define __PKPAYMENTMETHOD_H
+
+#import <Foundation/Foundation.h>
+#import <PassKit/PKConstants.h>
+
+@class CNContact;
+@class PKPaymentPass;
+@class PKSecureElementPass;
+
+NS_ASSUME_NONNULL_BEGIN
+API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0))
+@interface PKPaymentMethod : NSObject
+
+typedef NS_ENUM(NSUInteger, PKPaymentMethodType) {
+    PKPaymentMethodTypeUnknown  = 0,
+    PKPaymentMethodTypeDebit    = 1,
+    PKPaymentMethodTypeCredit   = 2,
+    PKPaymentMethodTypePrepaid  = 3,
+    PKPaymentMethodTypeStore    = 4
+} API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
+
+// A string describing the instrument that's suitable for display
+// This property will be nil prior to the user authorizing the payment
+@property (nonatomic, copy, readonly, nullable) NSString *displayName;
+
+// The payment network that backs the instrument. Suitable for display.
+// This property will be nil prior to the user authorizing the payment
+@property (nonatomic, copy, readonly, nullable) PKPaymentNetwork network;
+
+// The underlying instrument type (Credit, Debit, etc)
+@property (nonatomic, readonly) PKPaymentMethodType type;
+
+// The payment pass - will only be provided if your app is entitled to view the pass in question
+@property (nonatomic, copy, readonly, nullable) PKPaymentPass *paymentPass API_DEPRECATED("Use -[PKPass secureElementPass] instead", macos(10.16, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), watchos(3.0, API_TO_BE_DEPRECATED));
+@property (nonatomic, copy, readonly, nullable) PKSecureElementPass *secureElementPass API_AVAILABLE(ios(13.4), macos(10.16), watchos(6.2));
+
+// A partially redacted billing address. Only available if no shipping address info was requested.
+@property (nonatomic, copy, readonly, nullable) CNContact *billingAddress API_AVAILABLE(ios(13.0), macos(10.16), watchos(6.0));
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif // End __PKPAYMENTMETHOD_H
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentPass.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentPass.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentPass.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentPass.h	2020-06-18 00:29:56.000000000 -0400
@@ -0,0 +1,31 @@
+//
+//  PKPaymentPass.h
+//  PassKit
+//
+//  Copyright (c) 2014 Apple, Inc. All rights reserved.
+//
+
+#ifndef __PKPAYMENTPASS_H
+#define __PKPAYMENTPASS_H
+
+#import <PassKit/PKSecureElementPass.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_ENUM(NSUInteger, PKPaymentPassActivationState) {
+    PKPaymentPassActivationStateActivated,
+    PKPaymentPassActivationStateRequiresActivation,
+    PKPaymentPassActivationStateActivating,
+    PKPaymentPassActivationStateSuspended,
+    PKPaymentPassActivationStateDeactivated
+} API_DEPRECATED("Use PKSecureElementPassActivationState instead", macos(10.16, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), watchos(3.0, API_TO_BE_DEPRECATED));
+
+API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0))
+@interface PKPaymentPass : PKSecureElementPass
+
+@property (nonatomic, readonly) PKPaymentPassActivationState activationState API_DEPRECATED("Use [PKSecureElementPass passActivationState] instead", macos(10.16, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), watchos(3.0, API_TO_BE_DEPRECATED));
+
+@end
+NS_ASSUME_NONNULL_END
+
+#endif // End __PKPAYMENTPASS_H
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentRequest.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentRequest.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentRequest.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentRequest.h	2020-06-18 10:41:24.000000000 -0400
@@ -0,0 +1,180 @@
+//
+//  PKPaymentRequest.h
+//
+//  Copyright (c) 2014, Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <PassKit/PKConstants.h>
+
+#if TARGET_OS_IOS && !TARGET_OS_MACCATALYST
+#import <AddressBook/ABRecord.h>
+#endif // TARGET_OS_IOS
+
+#import <PassKit/PKConstants.h>
+
+#ifndef __PKPAYMENTREQUEST_H__
+#define __PKPAYMENTREQUEST_H__
+
+@class PKContact;
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_OPTIONS(NSUInteger, PKMerchantCapability) {
+    PKMerchantCapability3DS                                  = 1UL << 0,   // Merchant supports 3DS
+    PKMerchantCapabilityEMV                                  = 1UL << 1,   // Merchant supports EMV
+    PKMerchantCapabilityCredit NS_ENUM_AVAILABLE(10_16, 9_0) = 1UL << 2,   // Merchant supports credit
+    PKMerchantCapabilityDebit  NS_ENUM_AVAILABLE(10_16, 9_0) = 1UL << 3    // Merchant supports debit
+} API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0));
+
+typedef NS_OPTIONS(NSUInteger, PKAddressField) {
+    PKAddressFieldNone                               = 0UL,      // No address fields required.
+    PKAddressFieldPostalAddress                      = 1UL << 0, // Full street address including name, street, city, state/province, postal code, country.
+    PKAddressFieldPhone                              = 1UL << 1,
+    PKAddressFieldEmail                              = 1UL << 2,
+    PKAddressFieldName NS_ENUM_AVAILABLE(10_16, 8_3) = 1UL << 3,
+    PKAddressFieldAll                                = (PKAddressFieldPostalAddress|PKAddressFieldPhone|PKAddressFieldEmail|PKAddressFieldName)
+} API_DEPRECATED("Use PKContactField and -requiredShippingContactFields / -requiredBillingContactFields", ios(8.0, 11.0), watchos(3.0, 4.0));
+
+typedef NS_ENUM(NSUInteger, PKShippingType) {
+    PKShippingTypeShipping,
+    PKShippingTypeDelivery,
+    PKShippingTypeStorePickup,
+    PKShippingTypeServicePickup
+}  API_AVAILABLE(macos(10.16), ios(8.3), watchos(3.0));
+
+typedef NS_ENUM(NSUInteger, PKPaymentSummaryItemType) {
+    PKPaymentSummaryItemTypeFinal,      // The payment summary item's amount is known to be correct
+    PKPaymentSummaryItemTypePending     // The payment summary item's amount is estimated or unknown - e.g, a taxi fare
+}  API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
+
+// PKPaymentSummaryItem Defines a line-item for a payment such as tax, shipping, or discount.
+API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0))
+@interface PKPaymentSummaryItem : NSObject
+
++ (instancetype)summaryItemWithLabel:(NSString *)label amount:(NSDecimalNumber *)amount;
++ (instancetype)summaryItemWithLabel:(NSString *)label amount:(NSDecimalNumber *)amount type:(PKPaymentSummaryItemType)type API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
+
+// A short localized description of the item, e.g. "Tax" or "Gift Card".
+@property (nonatomic, copy) NSString *label;
+
+// Same currency as the enclosing PKPaymentRequest.  Negative values are permitted, for example when
+// redeeming a coupon. An amount is always required unless the summary item's type is set to pending
+@property (nonatomic, copy) NSDecimalNumber *amount;
+
+// Defaults to PKPaymentSummaryItemTypeFinal
+// Set to PKPaymentSummaryItemTypePending if the amount of the item is not known at this time
+@property (nonatomic, assign) PKPaymentSummaryItemType type API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
+
+@end
+
+// Defines a shipping method for delivering physical goods.
+API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0))
+@interface PKShippingMethod : PKPaymentSummaryItem
+
+// Application-defined unique identifier for this shipping method.  The application will receive this
+// in paymentAuthorizationViewController:didAuthorizePayment:completion:.
+@property (nonatomic, copy, nullable) NSString *identifier;
+
+// Additional localized information about the shipping method, e.g. "Ships in 24 hours" or
+// "Arrives Friday April 4."
+@property (nonatomic, copy, nullable) NSString *detail;
+
+@end
+
+// PKPaymentRequest defines an application's request to produce a payment instrument for the
+// purchase of goods and services. It encapsulates information about the selling party's payment
+// processing capabilities, an amount to pay, and the currency code.
+API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0))
+@interface PKPaymentRequest : NSObject
+
+// The payment networks and platforms supported for in-app payment
++ (NSArray<PKPaymentNetwork> *)availableNetworks API_AVAILABLE(macos(10.16), ios(10.0), watchos(3.0));
+
+// Convenience method to create a payment contact error with the supplied field
+// You may optionally provide a localized description to be displayed to the user.
+// Available display space for descriptions may be limited, so you should keep your messages concise
++ (NSError *)paymentContactInvalidErrorWithContactField:(PKContactField)field
+                                   localizedDescription:(nullable NSString *)localizedDescription API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+
+// Convenience method to create a payment shipping address error with the supplied CNPostalAddressKey and description
++ (NSError *)paymentShippingAddressInvalidErrorWithKey:(NSString *)postalAddressKey
+                                  localizedDescription:(nullable NSString *)localizedDescription API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+
+// Convenience method to create a payment billing address error with the supplied CNPostalAddressKey and description
++ (NSError *)paymentBillingAddressInvalidErrorWithKey:(NSString *)postalAddressKey
+                                 localizedDescription:(nullable NSString *)localizedDescription API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+
+// Convenience method to create a payment shipping address service error with the supplied description
++ (NSError *)paymentShippingAddressUnserviceableErrorWithLocalizedDescription:(nullable NSString *)localizedDescription API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+
+// Identifies the merchant, as previously agreed with Apple.  Must match one of the merchant
+// identifiers in the application's entitlement.
+@property (nonatomic, copy) NSString *merchantIdentifier;
+
+// The merchant's ISO country code.
+@property (nonatomic, copy) NSString *countryCode;
+
+// The payment networks supported by the merchant, for example @[ PKPaymentNetworkVisa,
+// PKPaymentNetworkMasterCard ].  This property constrains payment cards that may fund the payment.
+@property (nonatomic, copy) NSArray<PKPaymentNetwork> *supportedNetworks;
+
+// The payment processing capabilities of the merchant.
+@property (nonatomic, assign) PKMerchantCapability merchantCapabilities;
+
+// Array of PKPaymentSummaryItem objects which should be presented to the user.
+// The last item should be the total you wish to charge, and should not be pending
+@property (nonatomic, copy) NSArray<PKPaymentSummaryItem *> *paymentSummaryItems;
+
+// Currency code for this payment.
+@property (nonatomic, copy) NSString *currencyCode;
+
+// Indicates which billing contact fields the merchant requires in order to process a transaction.
+// Currently only postal address may be requested for billing contact. For all other fields use -requiredShippingContactFields
+@property (nonatomic, strong) NSSet<PKContactField> *requiredBillingContactFields API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+
+// Indicates which billing address fields are required. The default is PKAddressFieldNone.
+// This property is deprecated and should not be used.
+@property (nonatomic, assign) PKAddressField requiredBillingAddressFields API_DEPRECATED_WITH_REPLACEMENT("requiredBillingContactFields", ios(8.0, 11.0), watchos(2.0, 4.0));
+
+// If the merchant already has a billing address on file, set it here.
+@property (nonatomic, strong, nullable) PKContact *billingContact API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
+
+// Indicates which shipping contact fields the merchant requires in order to process a transactions
+//
+@property (nonatomic, strong) NSSet<PKContactField> *requiredShippingContactFields API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+
+// Indicates which shipping address fields are required. The default is PKAddressFieldNone.
+// This property is deprecated and should not be used
+@property (nonatomic, assign) PKAddressField requiredShippingAddressFields API_DEPRECATED_WITH_REPLACEMENT("requiredShippingContactFields", ios(8.0, 11.0), watchos(2.0, 4.0));
+
+// If the merchant already has a shipping address on file, set it here.
+@property (nonatomic, strong, nullable) PKContact *shippingContact API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
+
+// Shipping methods supported by the merchant.
+@property (nonatomic, copy, nullable) NSArray<PKShippingMethod *> *shippingMethods;
+
+// Indicates the display mode for the shipping (e.g, "Pick Up", "Ship To", "Deliver To"). Localized.
+// The default is PKShippingTypeShipping
+@property (nonatomic, assign) PKShippingType shippingType API_AVAILABLE(macos(10.16), ios(8.3), watchos(3.0));
+
+// Optional merchant-supplied information about the payment request.  Examples of this are an order
+// or cart identifier.  It will be signed and included in the resulting PKPaymentToken.
+@property (nonatomic, copy, nullable) NSData *applicationData;
+
+// Set of two-letter ISO 3166 country codes. When provided will filter the selectable payment passes to those
+// issued in the supported countries.
+@property (nonatomic, copy, nullable) NSSet<NSString *> *supportedCountries API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0));
+
+#if TARGET_OS_IOS && !TARGET_OS_MACCATALYST
+// These properties have been deprecated and should not be used.
+@property (nonatomic, assign, nullable) ABRecordRef shippingAddress __WATCHOS_PROHIBITED API_DEPRECATED("ABRecordRef has been deprecated, and does not support all available address properties. You should migrate to shippingContact.", ios(8.0, 9.0));
+
+@property (nonatomic, assign, nullable) ABRecordRef billingAddress __WATCHOS_PROHIBITED API_DEPRECATED("ABRecordRef has been deprecated, and does not support all available address properties. You should migrate to billingContact.", ios(8.0, 9.0));
+#endif
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif // __PKPAYMENTREQUEST_H__
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentRequestStatus.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentRequestStatus.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentRequestStatus.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentRequestStatus.h	2020-06-18 00:29:56.000000000 -0400
@@ -0,0 +1,88 @@
+//
+//  PKPaymentRequestStatus.h
+//
+//  Copyright © 2016 Apple, Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <PassKit/PKConstants.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class PKShippingMethod;
+@class PKPaymentSummaryItem;
+@class PKPaymentMerchantSession;
+
+API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0))
+@interface PKPaymentAuthorizationResult : NSObject
+
+- (instancetype)initWithStatus:(PKPaymentAuthorizationStatus)status
+                        errors:(nullable NSArray<NSError *> *)errors NS_DESIGNATED_INITIALIZER;
+
+// The status of the payment
+@property (nonatomic, assign) PKPaymentAuthorizationStatus status;
+
+// Any errors that applied. These errors will be displayed to the user to correct.
+// Errors should be ordered from most to least serious.
+// See PKError for specific NSError keys to use to enable rich error handling.
+@property (null_resettable, nonatomic, copy) NSArray<NSError *> *errors;
+
+@end
+
+API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0))
+@interface PKPaymentRequestUpdate : NSObject
+
+- (instancetype)initWithPaymentSummaryItems:(NSArray<PKPaymentSummaryItem *> *)paymentSummaryItems NS_DESIGNATED_INITIALIZER;
+
+// The status of the payment request update. Set PKPaymentAuthorizationStatusSuccess for a successful update,
+// and PKPaymentAuthorizationStatusFailure if you were unable to process the required changes.
+// PKPaymentAuthorizationStatusSuccess by default
+@property (nonatomic, assign) PKPaymentAuthorizationStatus status;
+
+// The new payment summary items to update the payment request with
+@property (nonatomic, copy) NSArray<PKPaymentSummaryItem *> *paymentSummaryItems;
+
+@end
+
+API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0))
+@interface PKPaymentRequestShippingContactUpdate : PKPaymentRequestUpdate
+
+// You may optionally supply errors here. 
+// See PKError for specific NSError keys to use.
+- (instancetype)initWithErrors:(nullable NSArray<NSError *> *)errors
+           paymentSummaryItems:(NSArray<PKPaymentSummaryItem *> *)paymentSummaryItems
+               shippingMethods:(NSArray<PKShippingMethod *> *)shippingMethods NS_DESIGNATED_INITIALIZER;
+
+@property (nonatomic, copy) NSArray<PKShippingMethod *> *shippingMethods;
+@property (null_resettable, nonatomic, copy) NSArray<NSError *> *errors;
+
+@end
+
+API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0))
+@interface PKPaymentRequestShippingMethodUpdate : PKPaymentRequestUpdate
+
+@end
+
+API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0))
+@interface PKPaymentRequestPaymentMethodUpdate : PKPaymentRequestUpdate
+
+// You may optionally supply errors here.
+// See PKError for specific NSError keys to use.
+- (instancetype)initWithErrors:(nullable NSArray<NSError *> *)errors
+           paymentSummaryItems:(NSArray<PKPaymentSummaryItem *> *)paymentSummaryItems NS_DESIGNATED_INITIALIZER;
+
+@property (null_resettable, nonatomic, copy) NSArray<NSError *> *errors;
+@end
+
+API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0))
+@interface PKPaymentRequestMerchantSessionUpdate : NSObject
+
+- (instancetype)initWithStatus:(PKPaymentAuthorizationStatus)status
+               merchantSession:(nullable PKPaymentMerchantSession *)session;
+
+@property (nonatomic, assign) PKPaymentAuthorizationStatus status;
+@property (nullable, nonatomic, strong) PKPaymentMerchantSession *session;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentToken.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentToken.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentToken.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentToken.h	2020-06-18 00:29:56.000000000 -0400
@@ -0,0 +1,38 @@
+//
+//  PKPaymentToken.h
+//
+//  Copyright (c) 2014, Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+@class PKPaymentMethod;
+
+NS_ASSUME_NONNULL_BEGIN
+
+// Contains the user's payment credentials, encrypted to the merchant.
+API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0))
+@interface PKPaymentToken : NSObject
+
+// Describes the properties of the underlying payment instrument selected to fund the payment
+@property (nonatomic, strong, readonly) PKPaymentMethod *paymentMethod API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
+
+// A string that describes the payment instrument the user has selected to fund the payment.
+// Suitable for display, e.g. "Amex 1234".
+@property (nonatomic, copy, readonly) NSString *paymentInstrumentName API_DEPRECATED("Use paymentMethod instead", ios(8.0, 9.0)) __WATCHOS_PROHIBITED;
+
+// Payment network for the card that funds the payment.
+@property (nonatomic, copy, readonly) NSString *paymentNetwork API_DEPRECATED("Use paymentMethod instead", ios(8.0, 9.0)) __WATCHOS_PROHIBITED;
+
+// A string that describes a globally unique identifier for this transaction that can be used
+// for receipt purposes.
+@property (nonatomic, copy, readonly) NSString *transactionIdentifier;
+
+// UTF-8 encoded JSON dictionary of encrypted payment data.  Ready for transmission to
+// merchant's e-commerce backend for decryption and submission to a payment processor's
+// gateway.
+@property (nonatomic, copy, readonly) NSData *paymentData;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKSecureElementPass.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKSecureElementPass.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKSecureElementPass.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKSecureElementPass.h	2020-06-18 00:29:56.000000000 -0400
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
+} NS_SWIFT_NAME(PKSecureElementPass.PassActivationState) API_AVAILABLE(macos(10.16), ios(13.4), watchos(6.2));
+
+API_AVAILABLE(macos(10.16), ios(13.4), watchos(6.2))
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
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKSuicaPassProperties.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKSuicaPassProperties.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKSuicaPassProperties.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKSuicaPassProperties.h	2020-06-18 00:29:56.000000000 -0400
@@ -0,0 +1,36 @@
+//
+//  PKSuicaPassProperties.h
+//  PassKit
+//
+//  Copyright (c) 2016 Apple, Inc. All rights reserved.
+//
+//
+
+#import <PassKit/PKTransitPassProperties.h>
+
+@class PKPass;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.1), watchos(3.1))
+@interface PKSuicaPassProperties : PKTransitPassProperties
+
+/// Properties for a given pass, or nil if the pass doesn’t support the set of properties being requested
++ (nullable instancetype)passPropertiesForPass:(PKPass *)pass;
+
+@property (nonatomic, copy, readonly) NSDecimalNumber *transitBalance;
+@property (nonatomic, copy, readonly) NSString *transitBalanceCurrencyCode;
+
+@property (nonatomic, assign, readonly, getter=isInStation) BOOL inStation;
+/// Note: isInShinkansenStation is not a subset of isInStation.
+@property (nonatomic, assign, readonly, getter=isInShinkansenStation) BOOL inShinkansenStation;
+
+@property (nonatomic, assign, getter=isBalanceAllowedForCommute, readonly) BOOL balanceAllowedForCommute API_AVAILABLE(ios(11.3), watchos(4.3));
+@property (nonatomic, assign, getter=isLowBalanceGateNotificationEnabled, readonly) BOOL lowBalanceGateNotificationEnabled API_AVAILABLE(ios(11.3), watchos(4.3));
+
+@property (nonatomic, assign, readonly, getter=isGreenCarTicketUsed) BOOL greenCarTicketUsed;
+@property (nonatomic, assign, readonly, getter=isBlacklisted) BOOL blacklisted;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKTransitPassProperties.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKTransitPassProperties.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKTransitPassProperties.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKTransitPassProperties.h	2020-06-18 00:29:56.000000000 -0400
@@ -0,0 +1,29 @@
+//
+//  PKTransitPassProperties.h
+//  PassKit
+//
+//  Copyright © 2017 Apple, Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class PKPass;
+
+API_AVAILABLE(ios(11.3), watchos(4.3))
+@interface PKTransitPassProperties : NSObject
+
++ (nullable instancetype)passPropertiesForPass:(PKPass *)pass;
+
+@property (nonatomic, copy, readonly) NSDecimalNumber *transitBalance;
+@property (nonatomic, copy, readonly) NSString *transitBalanceCurrencyCode;
+
+@property (nonatomic, assign, readonly, getter=isInStation) BOOL inStation;
+@property (nonatomic, assign, readonly, getter=isBlacklisted) BOOL blacklisted;
+
+@property (nonatomic, nullable, copy, readonly) NSDate *expirationDate; // nil if pass does not expire
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.apinotes /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.apinotes
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.apinotes	2020-06-18 00:27:52.000000000 -0400
@@ -0,0 +1,68 @@
+---
+Name: PassKit
+Protocols:
+- Name: PKPaymentAuthorizationControllerDelegate
+  Methods:
+  - Selector: 'paymentAuthorizationController:didSelectShippingMethod:completion:'
+    SwiftName: paymentAuthorizationController(_:didSelectShippingMethod:completion:)
+    MethodKind: Instance
+  - Selector: 'paymentAuthorizationController:didSelectPaymentMethod:completion:'
+    SwiftName: paymentAuthorizationController(_:didSelectPaymentMethod:completion:)
+    MethodKind: Instance
+  - Selector: 'paymentAuthorizationController:didSelectShippingMethod:handler:'
+    SwiftName: paymentAuthorizationController(_:didSelectShippingMethod:handler:)
+    MethodKind: Instance
+  - Selector: 'paymentAuthorizationController:didSelectPaymentMethod:handler:'
+    SwiftName: paymentAuthorizationController(_:didSelectPaymentMethod:handler:)
+    MethodKind: Instance
+Classes:
+- Name: PKAddPassButton
+  Methods:
+  - Selector: 'addPassButtonWithStyle:'
+    MethodKind: Class
+    Availability: nonswift
+    AvailabilityMsg: "prefer 'init'"
+- Name: PKPaymentButton
+  Methods:
+  - Selector: 'buttonWithType:style:'
+    MethodKind: Class
+    Availability: nonswift
+    AvailabilityMsg: "prefer 'init'"
+Tags:
+- Name: PKPassKitErrorCode
+  NSErrorDomain: PKPassKitErrorDomain
+- Name: PKPaymentErrorCode
+  NSErrorDomain: PKPaymentErrorDomain
+SwiftVersions:
+- Version: 3
+  Classes:
+  - Name: PKPaymentAuthorizationViewController
+    Methods:
+    - Selector: "initWithPaymentRequest:"
+      MethodKind: Instance
+      NullabilityOfRet: N
+  - Name: PKAddPassButton
+    Methods:
+    - Selector: 'addPassButtonWithStyle:'
+      MethodKind: Class
+      Availability: available
+  - Name: PKPaymentButton
+    Methods:
+    - Selector: 'buttonWithType:style:'
+      MethodKind: Class
+      Availability: available
+- Version: 4
+  Classes:
+  - Name: PKPass
+    Methods:
+    - Selector: "initWithData:error:"
+      MethodKind: Instance
+      NullabilityOfRet: N
+  - Name: PKAddPassesViewController
+    Methods:
+    - Selector: "initWithPass:"
+      MethodKind: Instance
+      NullabilityOfRet: N
+    - Selector: "initWithPasses:"
+      MethodKind: Instance
+      NullabilityOfRet: N
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.h	2020-06-18 00:29:56.000000000 -0400
@@ -0,0 +1,107 @@
+//
+//  PassKit.h
+//  PassKit
+//
+//  Copyright (c) 2011 Apple, Inc. All rights reserved.
+//
+
+#import <PassKit/PKConstants.h>
+#import <PassKit/PKObject.h>
+#import <PassKit/PKPass.h>
+#import <PassKit/PKSecureElementPass.h>
+#import <PassKit/PKPaymentPass.h>
+#import <PassKit/PKError.h>
+#import <PassKit/PKPassLibrary.h>
+#if __has_include(<PassKit/PKLabeledValue.h>)
+#import <PassKit/PKLabeledValue.h>
+#endif
+#import <PassKit/PKContact.h>
+#if __has_include(<PassKit/PKTransitPassProperties.h>)
+#import <PassKit/PKTransitPassProperties.h>
+#endif
+#if __has_include(<PassKit/PKSuicaPassProperties.h>)
+#import <PassKit/PKSuicaPassProperties.h>
+#endif
+#if __has_include(<PassKit/PKPaymentRequest.h>)
+#import <PassKit/PKPaymentRequest.h>
+#endif
+#if __has_include(<PassKit/PKPaymentRequestStatus.h>)
+#import <PassKit/PKPaymentRequestStatus.h>
+#endif
+#if __has_include(<PassKit/PKPayment.h>)
+#import <PassKit/PKPayment.h>
+#endif
+#if __has_include(<PassKit/PKPaymentMethod.h>)
+#import <PassKit/PKPaymentMethod.h>
+#endif
+#if __has_include(<PassKit/PKPaymentToken.h>)
+#import <PassKit/PKPaymentToken.h>
+#endif
+#if TARGET_OS_IPHONE || TARGET_OS_OSX
+#if __has_include(<PassKit/PKPaymentAuthorizationViewController.h>)
+#import <PassKit/PKPaymentAuthorizationViewController.h>
+#endif
+#if __has_include(<PassKit/PKPaymentAuthorizationController.h>)
+#import <PassKit/PKPaymentAuthorizationController.h>
+#endif
+#if __has_include(<PassKit/PKAddPassButton.h>)
+#import <PassKit/PKAddPassButton.h>
+#endif
+#if __has_include(<PassKit/PKPaymentButton.h>)
+#import <PassKit/PKPaymentButton.h>
+#endif
+#if __has_include(<PassKit/PKAddPassesViewController.h>)
+#import <PassKit/PKAddPassesViewController.h>
+#endif
+#if __has_include(<PassKit/PKAddPaymentPassRequest.h>)
+#import <PassKit/PKAddPaymentPassRequest.h>
+#endif
+#if __has_include(<PassKit/PKAddPaymentPassViewController.h>)
+#import <PassKit/PKAddPaymentPassViewController.h>
+#endif
+#if __has_include(<PassKit/PKDisbursementVoucher.h>)
+#import <PassKit/PKDisbursementVoucher.h>
+#endif
+#if __has_include(<PassKit/PKDisbursementRequest.h>)
+#import <PassKit/PKDisbursementRequest.h>
+#endif
+#if __has_include(<PassKit/PKDisbursementAuthorizationController.h>)
+#import <PassKit/PKDisbursementAuthorizationController.h>
+#endif
+#if __has_include(<PassKit/PKPaymentInformationEventExtension.h>)
+#import <PassKit/PKPaymentInformationEventExtension.h>
+#endif
+#if __has_include(<PassKit/PKBarcodeEventMetadataRequest.h>)
+#import <PassKit/PKBarcodeEventMetadataRequest.h>
+#endif
+#if __has_include(<PassKit/PKAddSecureElementPassViewController.h>)
+#import <PassKit/PKAddSecureElementPassViewController.h>
+#endif
+#if __has_include(<PassKit/PKAddSecureElementPassConfiguration.h>)
+#import <PassKit/PKAddSecureElementPassConfiguration.h>
+#endif
+#if __has_include(<PassKit/PKAddCarKeyPassConfiguration.h>)
+#import <PassKit/PKAddCarKeyPassConfiguration.h>
+#endif
+#if __has_include(<PassKit/PKPaymentMerchantSession.h>)
+#import <PassKit/PKPaymentMerchantSession.h>
+#endif
+#if __has_include(<PassKit/PKAddTicketConfiguration.h>)
+#import <PassKit/PKAddTicketConfiguration.h>
+#endif
+#if __has_include(<PassKit/PKIssuerProvisioningExtensionAuthorizationProviding.h>)
+#import <PassKit/PKIssuerProvisioningExtensionAuthorizationProviding.h>
+#endif
+#if __has_include(<PassKit/PKIssuerProvisioningExtensionHandler.h>)
+#import <PassKit/PKIssuerProvisioningExtensionHandler.h>
+#endif
+#if __has_include(<PassKit/PKIssuerProvisioningExtensionStatus.h>)
+#import <PassKit/PKIssuerProvisioningExtensionStatus.h>
+#endif
+#if __has_include(<PassKit/PKIssuerProvisioningExtensionPassEntry.h>)
+#import <PassKit/PKIssuerProvisioningExtensionPassEntry.h>
+#endif
+#if __has_include(<PassKit/PKIssuerProvisioningExtensionPaymentPassEntry.h>)
+#import <PassKit/PKIssuerProvisioningExtensionPaymentPassEntry.h>
+#endif
+#endif // TARGET_OS_IPHONE || TARGET_OS_OSX

```