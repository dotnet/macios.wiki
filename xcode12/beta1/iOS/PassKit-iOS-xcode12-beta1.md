# PassKit.framework
https://github.com/xamarin/xamarin-macios/pull/9218

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddCarKeyPassConfiguration.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddCarKeyPassConfiguration.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddCarKeyPassConfiguration.h	2020-05-02 22:39:07.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddCarKeyPassConfiguration.h	2020-06-18 10:42:44.000000000 -0400
@@ -7,11 +7,11 @@
 
 #import <Foundation/Foundation.h>
 
-#import "PKAddSecureElementPassConfiguration.h"
+#import <PassKit/PKAddSecureElementPassConfiguration.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(watchos)
+API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(watchos, tvos)
 @interface PKAddCarKeyPassConfiguration : PKAddSecureElementPassConfiguration
 
 - (instancetype)init;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPassButton.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPassButton.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPassButton.h	2020-05-02 22:39:07.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPassButton.h	2020-06-18 10:42:44.000000000 -0400
@@ -4,6 +4,9 @@
 //
 //  Copyright © 2015 Apple, Inc. All rights reserved.
 //
+
+#import <TargetConditionals.h>
+
 #if TARGET_OS_IOS
 
 #import <UIKit/UIKit.h>
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPassesViewController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPassesViewController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPassesViewController.h	2020-05-02 22:39:07.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPassesViewController.h	2020-06-18 10:42:44.000000000 -0400
@@ -5,6 +5,8 @@
 //  Copyright (c) 2011 Apple, Inc. All rights reserved.
 //
 
+#import <TargetConditionals.h>
+
 #if TARGET_OS_IPHONE
 
 #import <UIKit/UIKit.h>
@@ -29,7 +31,7 @@
 - (nullable instancetype)initWithPasses:(NSArray<PKPass *> *)passes API_AVAILABLE(ios(7.0));
 + (BOOL)canAddPasses API_AVAILABLE(ios(8.0));
 
-@property(nonatomic,assign,nullable) id <PKAddPassesViewControllerDelegate> delegate;
+@property(nonatomic, weak, nullable) id <PKAddPassesViewControllerDelegate> delegate;
 
 @end
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPaymentPassViewController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPaymentPassViewController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPaymentPassViewController.h	2020-05-02 22:39:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPaymentPassViewController.h	2020-06-18 10:42:44.000000000 -0400
@@ -5,17 +5,20 @@
 //  Copyright © 2015 Apple, Inc. All rights reserved.
 //
 
+#import <TargetConditionals.h>
+
 #if TARGET_OS_IPHONE
 
 #import <UIKit/UIKit.h>
-#import <PassKit/PKAddPaymentPassRequest.h>
-#import <PassKit/PKConstants.h>
-#import <PassKit/PKError.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
-@class PKAddPaymentPassViewController, PKPaymentPass;
+@class PKAddPaymentPassRequest;
+@class PKAddPaymentPassRequestConfiguration;
+@class PKAddPaymentPassViewController;
+@class PKPaymentPass;
 
+API_AVAILABLE(ios(9.0))
 @protocol PKAddPaymentPassViewControllerDelegate<NSObject>
 
 /* Certificates is an array of NSData, each a DER encoded X.509 certificate, with the leaf first and root last.
@@ -50,4 +53,4 @@
 
 NS_ASSUME_NONNULL_END
 
-#endif
+#endif // TARGET_OS_IPHONE
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddSecureElementPassConfiguration.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddSecureElementPassConfiguration.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddSecureElementPassConfiguration.h	2020-05-02 22:39:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddSecureElementPassConfiguration.h	2020-06-18 10:42:44.000000000 -0400
@@ -9,7 +9,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(watchos)
+API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(watchos, tvos)
 @interface PKAddSecureElementPassConfiguration : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddSecureElementPassViewController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddSecureElementPassViewController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddSecureElementPassViewController.h	2020-05-02 22:39:07.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddSecureElementPassViewController.h	2020-06-18 10:42:44.000000000 -0400
@@ -4,7 +4,10 @@
 //
 //  Copyright © 2020 Apple, Inc. All rights reserved.
 //
-#if TARGET_OS_IPHONE
+
+#import <TargetConditionals.h>
+
+#if TARGET_OS_IOS
 
 #import <UIKit/UIKit.h>
 
@@ -14,6 +17,7 @@
 @class PKAddSecureElementPassConfiguration;
 @class PKAddSecureElementPassViewController;
 
+API_AVAILABLE(ios(13.4))
 @protocol PKAddSecureElementPassViewControllerDelegate <NSObject>
 
 - (void)addSecureElementPassViewController:(PKAddSecureElementPassViewController *)controller
@@ -35,4 +39,4 @@
 
 NS_ASSUME_NONNULL_END
 
-#endif // TARGET_OS_IPHONE
+#endif // TARGET_OS_IOS
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddTicketConfiguration.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddTicketConfiguration.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddTicketConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddTicketConfiguration.h	2020-06-18 10:42:44.000000000 -0400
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
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKBarcodeEventMetadataRequest.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKBarcodeEventMetadataRequest.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKBarcodeEventMetadataRequest.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKBarcodeEventMetadataRequest.h	2020-06-18 10:42:44.000000000 -0400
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
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKConstants.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKConstants.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKConstants.h	2020-05-02 22:36:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKConstants.h	2020-06-18 10:56:16.000000000 -0400
@@ -15,33 +15,34 @@
 extern PKEncryptionScheme const PKEncryptionSchemeRSA_V2 API_AVAILABLE(ios(10.0));
 
 typedef NSString * PKPaymentNetwork NS_EXTENSIBLE_STRING_ENUM;
-extern PKPaymentNetwork const PKPaymentNetworkAmex API_AVAILABLE(ios(8.0), watchos(3.0));
-extern PKPaymentNetwork const PKPaymentNetworkCarteBancaire API_DEPRECATED("Use PKPaymentNetworkCartesBancaires instead.", macos(10.12, 10.13), ios(10.3, 11.0), watchos(3.2, 4.0));
-extern PKPaymentNetwork const PKPaymentNetworkCarteBancaires API_DEPRECATED("Use PKPaymentNetworkCartesBancaires instead.", macos(10.13, 10.13), ios(11.0, 11.2), watchos(4.0, 4.2));
-extern PKPaymentNetwork const PKPaymentNetworkCartesBancaires API_AVAILABLE(ios(11.2), watchos(4.2));
-extern PKPaymentNetwork const PKPaymentNetworkChinaUnionPay API_AVAILABLE(ios(9.2), watchos(3.0));
-extern PKPaymentNetwork const PKPaymentNetworkDiscover API_AVAILABLE(ios(9.0), watchos(3.0));
-extern PKPaymentNetwork const PKPaymentNetworkEftpos API_AVAILABLE(ios(12.0), watchos(5.0));
-extern PKPaymentNetwork const PKPaymentNetworkElectron API_AVAILABLE(ios(12.0), watchos(5.0));
-extern PKPaymentNetwork const PKPaymentNetworkElo API_AVAILABLE(macos(10.14.2), ios(12.1.1), watchos(5.1.2));
-extern PKPaymentNetwork const PKPaymentNetworkIDCredit API_AVAILABLE(ios(10.3), watchos(3.2));
-extern PKPaymentNetwork const PKPaymentNetworkInterac API_AVAILABLE(ios(9.2), watchos(3.0));
-extern PKPaymentNetwork const PKPaymentNetworkJCB API_AVAILABLE(ios(10.1), watchos(3.1));
-extern PKPaymentNetwork const PKPaymentNetworkMada API_AVAILABLE(macos(10.14.2), ios(12.1.1), watchos(5.1.2));
-extern PKPaymentNetwork const PKPaymentNetworkMaestro API_AVAILABLE(ios(12.0), watchos(5.0));
-extern PKPaymentNetwork const PKPaymentNetworkMasterCard API_AVAILABLE(ios(8.0), watchos(3.0));
-extern PKPaymentNetwork const PKPaymentNetworkPrivateLabel API_AVAILABLE(ios(9.0), watchos(3.0));
-extern PKPaymentNetwork const PKPaymentNetworkQuicPay API_AVAILABLE(ios(10.3), watchos(3.2));
-extern PKPaymentNetwork const PKPaymentNetworkSuica API_AVAILABLE(ios(10.1), watchos(3.1));
-extern PKPaymentNetwork const PKPaymentNetworkVisa API_AVAILABLE(ios(8.0), watchos(3.0));
-extern PKPaymentNetwork const PKPaymentNetworkVPay API_AVAILABLE(ios(12.0), watchos(5.0));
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
 
 typedef NSString * PKContactField NS_STRING_ENUM;
-extern PKContactField const PKContactFieldPostalAddress API_AVAILABLE(ios(11.0), watchos(4.0));
-extern PKContactField const PKContactFieldEmailAddress  API_AVAILABLE(ios(11.0), watchos(4.0));
-extern PKContactField const PKContactFieldPhoneNumber   API_AVAILABLE(ios(11.0), watchos(4.0));
-extern PKContactField const PKContactFieldName          API_AVAILABLE(ios(11.0), watchos(4.0));
-extern PKContactField const PKContactFieldPhoneticName  API_AVAILABLE(ios(11.0), watchos(4.0));
+extern PKContactField const PKContactFieldPostalAddress API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+extern PKContactField const PKContactFieldEmailAddress  API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+extern PKContactField const PKContactFieldPhoneNumber   API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+extern PKContactField const PKContactFieldName          API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+extern PKContactField const PKContactFieldPhoneticName  API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
 
 
 typedef NS_ENUM(NSInteger, PKPaymentAuthorizationStatus) {
@@ -52,26 +53,35 @@
     PKPaymentAuthorizationStatusInvalidShippingPostalAddress API_DEPRECATED("Use PKPaymentAuthorizationResult with PKPaymentAuthorizationStatusFailure and include the result of -paymentShippingAddressInvalidErrorWithKey:localizedDescription: in the errors array.", ios(8.0, 11.0), watchos(3.0, 4.0)), // Supplied postal address is insufficient or otherwise invalid
     PKPaymentAuthorizationStatusInvalidShippingContact API_DEPRECATED("Use PKPaymentAuthorizationResult with PKPaymentAuthorizationStatusFailure and include the result of -paymentContactInvalidErrorWithContactField:localizedDescription: in the errors array.", ios(8.0, 11.0), watchos(3.0, 4.0)), // Supplied contact information is insufficient or otherwise invalid
 
-    PKPaymentAuthorizationStatusPINRequired API_AVAILABLE(ios(9.2), watchos(3.0)),  // Transaction requires PIN entry.
-    PKPaymentAuthorizationStatusPINIncorrect API_AVAILABLE(ios(9.2), watchos(3.0)), // PIN was not entered correctly, retry.
-    PKPaymentAuthorizationStatusPINLockout API_AVAILABLE(ios(9.2), watchos(3.0)),    // PIN retry limit exceeded.
-} API_AVAILABLE(ios(8.0), watchos(3.0));
+    PKPaymentAuthorizationStatusPINRequired API_AVAILABLE(macos(10.16), ios(9.2), watchos(3.0)),  // Transaction requires PIN entry.
+    PKPaymentAuthorizationStatusPINIncorrect API_AVAILABLE(macos(10.16), ios(9.2), watchos(3.0)), // PIN was not entered correctly, retry.
+    PKPaymentAuthorizationStatusPINLockout API_AVAILABLE(macos(10.16), ios(9.2), watchos(3.0)),    // PIN retry limit exceeded.
+} API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0));
 
 typedef NS_ENUM(NSInteger, PKPaymentButtonStyle) {
     PKPaymentButtonStyleWhite = 0,
     PKPaymentButtonStyleWhiteOutline,
-    PKPaymentButtonStyleBlack
-} API_AVAILABLE(ios(8.3), watchos(3.0));
+    PKPaymentButtonStyleBlack,
+    PKPaymentButtonStyleAutomatic API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0)) // Automatically switches appearance based on the user interface style
+} API_AVAILABLE(macos(10.16), ios(8.3), watchos(3.0));
 
 typedef NS_ENUM(NSInteger, PKPaymentButtonType) {
     PKPaymentButtonTypePlain = 0,
     PKPaymentButtonTypeBuy,
-    PKPaymentButtonTypeSetUp API_AVAILABLE(ios(9.0), watchos(3.0)),
-    PKPaymentButtonTypeInStore API_AVAILABLE(ios(10.0), watchos(3.0)),
-    PKPaymentButtonTypeDonate  API_AVAILABLE(ios(10.2), watchos(3.2)),
-    PKPaymentButtonTypeCheckout  API_AVAILABLE(ios(12.0), watchos(5.0)),
-    PKPaymentButtonTypeBook  API_AVAILABLE(ios(12.0), watchos(5.0)),
-    PKPaymentButtonTypeSubscribe  API_AVAILABLE(ios(12.0), watchos(5.0))
-} API_AVAILABLE(ios(8.3), watchos(3.0));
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
 
 #endif // PKCONSTANTS_H
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKContact.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKContact.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKContact.h	2020-05-02 22:39:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKContact.h	2020-06-18 10:42:43.000000000 -0400
@@ -10,7 +10,7 @@
 #import <Contacts/Contacts.h>
 #endif
 
-API_AVAILABLE(ios(9.0), watchos(3.0))
+API_AVAILABLE(macos(10.12), ios(9.0), watchos(3.0))
 @interface PKContact : NSObject
 
 @property (nonatomic, strong, nullable) NSPersonNameComponents *name;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementAuthorizationController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementAuthorizationController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementAuthorizationController.h	2020-05-02 22:39:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementAuthorizationController.h	2020-06-18 10:42:44.000000000 -0400
@@ -34,7 +34,7 @@
                                             delegate:(id<PKDisbursementAuthorizationControllerDelegate>)delegate API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(tvos, watchos, macos);
 
 // The controller's delegate.
-@property (nonatomic, assign, readonly) id<PKDisbursementAuthorizationControllerDelegate> delegate API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(tvos, watchos, macos);
+@property (nonatomic, weak, readonly) id<PKDisbursementAuthorizationControllerDelegate> delegate API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(tvos, watchos, macos);
 
 // This presents the Apple Pay sheet. If the sheet is presented successfully, success is YES. Otherwise, an error will be returned.
 - (void)authorizeDisbursementWithCompletion:(void(^)(BOOL success, NSError * _Nullable error))completion API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(tvos, watchos, macos);
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionAuthorizationProviding.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionAuthorizationProviding.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionAuthorizationProviding.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionAuthorizationProviding.h	2020-06-18 10:42:43.000000000 -0400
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
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionHandler.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionHandler.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionHandler.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionHandler.h	2020-06-18 10:42:44.000000000 -0400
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
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionPassEntry.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionPassEntry.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionPassEntry.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionPassEntry.h	2020-06-18 10:42:44.000000000 -0400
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
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionPaymentPassEntry.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionPaymentPassEntry.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionPaymentPassEntry.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionPaymentPassEntry.h	2020-06-18 10:42:44.000000000 -0400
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
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionStatus.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionStatus.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionStatus.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKIssuerProvisioningExtensionStatus.h	2020-06-18 10:42:44.000000000 -0400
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
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPass.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPass.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPass.h	2020-05-02 22:39:07.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPass.h	2020-06-18 10:42:44.000000000 -0400
@@ -12,11 +12,11 @@
 
 typedef NS_ENUM(NSUInteger, PKPassType) {
     PKPassTypeBarcode,
-    PKPassTypeSecureElement API_AVAILABLE(macos(10.15.4), ios(13.4), watchos(6.2)),
+    PKPassTypeSecureElement API_AVAILABLE(macos(10.16), ios(13.4), watchos(6.2)),
     PKPassTypePayment API_DEPRECATED("Use PKPassTypeSecureElement instead", macos(10.12, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), watchos(3.0, API_TO_BE_DEPRECATED)) = PKPassTypeSecureElement,
     
     PKPassTypeAny = ~(NSUInteger)0
-} API_AVAILABLE(ios(8.0), watchos(3.0));
+} API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0));
 
 @class PKPaymentPass;
 @class PKSecureElementPass;
@@ -30,9 +30,9 @@
 
 - (nullable instancetype)initWithData:(NSData *)data error:(NSError **)error;
 
-@property (nonatomic, assign, readonly) PKPassType           passType API_AVAILABLE(ios(8.0), watchos(3.0));
-@property (nonatomic, readonly, nullable) PKPaymentPass      *paymentPass API_DEPRECATED("Use -[PKPass secureElementPass] instead", macos(10.12, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), watchos(3.0, API_TO_BE_DEPRECATED));
-@property (nonatomic, readonly, nullable) PKSecureElementPass *secureElementPass API_AVAILABLE(macos(10.15.4), ios(13.4), watchos(6.2));
+@property (nonatomic, assign, readonly) PKPassType           passType API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0));
+@property (nonatomic, readonly, nullable) PKPaymentPass      *paymentPass API_DEPRECATED("Use -[PKPass secureElementPass] instead", macos(10.16, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), watchos(3.0, API_TO_BE_DEPRECATED));
+@property (nonatomic, readonly, nullable) PKSecureElementPass *secureElementPass API_AVAILABLE(macos(10.16), ios(13.4), watchos(6.2));
 
 @property (nonatomic, copy, readonly) NSString               *serialNumber;
 @property (nonatomic, copy, readonly) NSString               *passTypeIdentifier;
@@ -47,12 +47,12 @@
 @property (nonatomic, copy, readonly) NSString               *localizedDescription; // e.g. "SFO -> LHR"
 @property (nonatomic, copy, readonly) NSString               *organizationName; // e.g. "Great Airways"
 @property (nonatomic, copy, readonly, nullable) NSDate       *relevantDate; // may be useful for sorting
-@property (nonatomic, copy, readonly, nullable) NSDictionary *userInfo API_AVAILABLE(ios(7.0), watchos(3.0));
+@property (nonatomic, copy, readonly, nullable) NSDictionary *userInfo API_AVAILABLE(macos(10.16), ios(7.0), watchos(3.0));
 
 @property (nonatomic, copy, readonly, nullable) NSURL *passURL; // open to view pass in Wallet app
 
-@property (nonatomic, assign, readonly, getter=isRemotePass)   BOOL       remotePass API_AVAILABLE(ios(9.0), watchos(3.0));
-@property (nonatomic, copy, readonly)                          NSString   *deviceName API_AVAILABLE(ios(9.0), watchos(3.0));
+@property (nonatomic, assign, readonly, getter=isRemotePass)   BOOL       remotePass API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
+@property (nonatomic, copy, readonly)                          NSString   *deviceName API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
 
 - (nullable id)localizedValueForFieldKey:(NSString *)key; // IBOutlet-like; allows access to field data from pass file format
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPassLibrary.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPassLibrary.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPassLibrary.h	2020-03-09 19:10:22.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPassLibrary.h	2020-06-18 00:36:20.000000000 -0400
@@ -46,7 +46,7 @@
 // If this pass library supports activating payment passes, this method will return YES. Otherwise, NO will be returned.
 - (BOOL)isPaymentPassActivationAvailable API_DEPRECATED("Use -[PKPassLibrary isSecureElementPassActivationAvailable] instead", ios(9.0, API_TO_BE_DEPRECATED));
 
-@property(nonatomic, assign, readonly, getter=isSecureElementPassActivationAvailable) BOOL secureElementPassActivationAvailable API_AVAILABLE(ios(13.4));
+@property (nonatomic, assign, readonly, getter=isSecureElementPassActivationAvailable) BOOL secureElementPassActivationAvailable API_AVAILABLE(ios(13.4));
 
 // These return only local passes the process is entitled to access.
 - (NSArray<PKPass *> *)passes;
@@ -56,7 +56,7 @@
 // This returns the remote payment passes from attached devices
 - (NSArray<PKPaymentPass *> *)remotePaymentPasses API_DEPRECATED("Use -[PKPassLibrary remoteSecureElementPasses] instead", ios(9.0, API_TO_BE_DEPRECATED));
 
-@property(nonatomic, copy, readonly) NSArray<PKSecureElementPass *> *remoteSecureElementPasses API_AVAILABLE(ios(13.4));
+@property (nonatomic, copy, readonly) NSArray<PKSecureElementPass *> *remoteSecureElementPasses API_AVAILABLE(ios(13.4));
 
 - (void)removePass:(PKPass *)pass;
 
@@ -79,7 +79,7 @@
 - (void)openPaymentSetup API_AVAILABLE(ios(8.3)) __WATCHOS_PROHIBITED;
 
 // Presents the pass for use above the current application. The pass must already be in the pass library for this to have effect.
-- (void)presentPaymentPass:(PKPaymentPass *)pass API_DEPRECATED("Use -[PKPassLibrary remoteSecureElementPasses] instead", ios(10.0, API_TO_BE_DEPRECATED)) __WATCHOS_PROHIBITED;
+- (void)presentPaymentPass:(PKPaymentPass *)pass API_DEPRECATED("Use -[PKPassLibrary presentSecureElementPass:] instead", ios(10.0, API_TO_BE_DEPRECATED)) __WATCHOS_PROHIBITED;
 - (void)presentSecureElementPass:(PKSecureElementPass *)pass API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(watchos);
 
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPayment.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPayment.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPayment.h	2020-05-02 22:41:53.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPayment.h	2020-06-18 10:42:44.000000000 -0400
@@ -4,6 +4,8 @@
 //  Copyright (c) 2014 Apple, Inc. All rights reserved.
 //
 
+#import <TargetConditionals.h>
+
 #if TARGET_OS_IOS && !TARGET_OS_MACCATALYST
 #import <AddressBook/ABRecord.h>
 #endif // TARGET_OS_IOS && !TARGET_OS_MACCATALYST
@@ -16,7 +18,7 @@
 // have a PKPaymentToken which contains a payment credential encrypted to the merchant
 // identifier specified in the request, and when requested, the user's shipping address
 // and chosen shipping method.
-API_AVAILABLE(ios(8.0), watchos(3.0))
+API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0))
 @interface PKPayment : NSObject
 
 // A PKPaymentToken which contains an encrypted payment credential.
@@ -26,7 +28,7 @@
 // constrained to those specified in the requiredBillingAddressFields property of the original
 // PKPaymentRequest object.  This property is only set when the application has set
 // the requiredBillingAddressFields property of the PKPaymentRequest.
-@property (nonatomic, strong, readonly, nullable) PKContact *billingContact API_AVAILABLE(ios(9.0), watchos(3.0));
+@property (nonatomic, strong, readonly, nullable) PKContact *billingContact API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
 
 #if TARGET_OS_IOS && !TARGET_OS_MACCATALYST
 @property (nonatomic, assign, readonly, nullable) ABRecordRef billingAddress API_DEPRECATED("Use billingContact instead", ios(8.0, 9.0)) __WATCHOS_PROHIBITED;
@@ -36,7 +38,7 @@
 // constrained to those specified in the requiredShippingAddressFields property of the original
 // PKPaymentRequest object.  This property is only set when the application has set
 // the requiredShippingAddressFields property of the PKPaymentRequest.
-@property (nonatomic, strong, readonly, nullable) PKContact *shippingContact API_AVAILABLE(ios(9.0), watchos(3.0));
+@property (nonatomic, strong, readonly, nullable) PKContact *shippingContact API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
 
 #if TARGET_OS_IOS && !TARGET_OS_MACCATALYST
 @property (nonatomic, assign, readonly, nullable) ABRecordRef shippingAddress API_DEPRECATED("Use shippingContact instead", ios(8.0, 9.0)) __WATCHOS_PROHIBITED;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationController.h	2020-03-05 01:48:51.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationController.h	2020-06-18 00:36:20.000000000 -0400
@@ -4,11 +4,20 @@
 //
 //  Copyright © 2015 Apple, Inc. All rights reserved.
 //
-#if TARGET_OS_IPHONE
+
+#import <TargetConditionals.h>
+
+#if TARGET_OS_OSX || TARGET_OS_IPHONE
 
 #import <PassKit/PKConstants.h>
 #import <PassKit/PKPaymentRequest.h>
 
+#if TARGET_OS_IPHONE
+@class UIWindow;
+#else // TARGET_OS_OSX
+@class NSWindow;
+#endif
+
 NS_ASSUME_NONNULL_BEGIN
 
 @class PKPayment;
@@ -21,6 +30,7 @@
 @class PKPaymentRequestPaymentMethodUpdate;
 @class PKPaymentRequestShippingMethodUpdate;
 @class PKPaymentRequestShippingContactUpdate;
+@class PKPaymentRequestMerchantSessionUpdate;
 
 @protocol PKPaymentAuthorizationControllerDelegate <NSObject>
 
@@ -44,7 +54,7 @@
 // by submitting the payment credential to a processing gateway for payment authorization.
 - (void)paymentAuthorizationController:(PKPaymentAuthorizationController *)controller
                    didAuthorizePayment:(PKPayment *)payment
-                               handler:(void (^)(PKPaymentAuthorizationResult *result))completion API_AVAILABLE(ios(11.0), watchos(4.0));
+                               handler:(void (^)(PKPaymentAuthorizationResult *result))completion API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
 
 - (void)paymentAuthorizationController:(PKPaymentAuthorizationController *)controller
                    didAuthorizePayment:(PKPayment *)payment
@@ -54,6 +64,8 @@
 // the side button. Optional.
 - (void)paymentAuthorizationControllerWillAuthorizePayment:(PKPaymentAuthorizationController *)controller;
 
+- (void)paymentAuthorizationController:(PKPaymentAuthorizationController *)controller
+       didRequestMerchantSessionUpdate:(void (^)(PKPaymentRequestMerchantSessionUpdate *update))handler API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0));
 
 // Sent when the user has selected a new shipping method.  The delegate should determine
 // shipping costs based on the shipping method and either the shipping address contact in the original
@@ -66,11 +78,11 @@
 // until it has invoked the completion block.
 - (void)paymentAuthorizationController:(PKPaymentAuthorizationController *)controller
                didSelectShippingMethod:(PKShippingMethod *)shippingMethod
-                               handler:(void (^)(PKPaymentRequestShippingMethodUpdate *requestUpdate))completion API_AVAILABLE(ios(11.0), watchos(4.0));
+                               handler:(void (^)(PKPaymentRequestShippingMethodUpdate *requestUpdate))completion API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
 
 - (void)paymentAuthorizationController:(PKPaymentAuthorizationController *)controller
               didSelectShippingContact:(PKContact *)contact
-                               handler:(void (^)(PKPaymentRequestShippingContactUpdate *requestUpdate))completion API_AVAILABLE(ios(11.0), watchos(4.0));
+                               handler:(void (^)(PKPaymentRequestShippingContactUpdate *requestUpdate))completion API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
 
 
 // Sent when the user has selected a new payment card.  Use this delegate callback if you need to
@@ -81,7 +93,7 @@
 
 - (void)paymentAuthorizationController:(PKPaymentAuthorizationController *)controller
                 didSelectPaymentMethod:(PKPaymentMethod *)paymentMethod
-                               handler:(void (^)(PKPaymentRequestPaymentMethodUpdate *requestUpdate))completion API_AVAILABLE(ios(11.0), watchos(4.0));
+                               handler:(void (^)(PKPaymentRequestPaymentMethodUpdate *requestUpdate))completion API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
 
 // These delegate methods are deprecated and have been replaced with new callbacks that allow more granular
 // and comprehensive errors to be surfaced to users
@@ -98,11 +110,25 @@
                 didSelectPaymentMethod:(PKPaymentMethod *)paymentMethod
                             completion:(void (^)(NSArray<PKPaymentSummaryItem *> *summaryItems))completion API_DEPRECATED("Use paymentAuthorizationController:didSelectPaymentMethod:handler: instead to provide more granular errors", ios(10.0, 11.0), watchos(3.0, 4.0));
 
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
 @end
 
 // PKPaymentAuthorizationController prompts the user to authorize a PKPaymentRequest, funding the
 // payment amount with a valid payment card.
-API_AVAILABLE(ios(10.0), watchos(3.0))
+API_AVAILABLE(macos(10.16), ios(10.0), watchos(3.0))
 @interface PKPaymentAuthorizationController : NSObject
 
 // Determine whether this device can process payment requests.
@@ -141,4 +167,4 @@
 
 NS_ASSUME_NONNULL_END
 
-#endif
+#endif // TARGET_OS_IPHONE
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationViewController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationViewController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationViewController.h	2020-03-07 11:19:32.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationViewController.h	2020-06-18 10:42:44.000000000 -0400
@@ -4,6 +4,9 @@
 //
 //  Copyright (c) 2014 Apple, Inc. All rights reserved.
 //
+
+#import <TargetConditionals.h>
+
 #if !TARGET_OS_WATCH && !TARGET_OS_TV
 
 #if TARGET_OS_IPHONE
@@ -13,11 +16,11 @@
 #endif
 #else
 #import <AppKit/AppKit.h>
-#import <AddressBook/ABAddressBookC.h>
 #endif
 
 #import <PassKit/PKConstants.h>
 #import <PassKit/PKPaymentRequest.h>
+#import <PassKit/PKPaymentAuthorizationViewControllerDelegate.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -28,107 +31,16 @@
 @class PKPaymentSummaryItem;
 @class PKPaymentAuthorizationResult;
 @class PKPaymentRequestPaymentMethodUpdate;
-@class PKPaymentAuthorizationViewController;
 @class PKPaymentRequestShippingMethodUpdate;
 @class PKPaymentRequestShippingContactUpdate;
 
-@protocol PKPaymentAuthorizationViewControllerDelegate <NSObject>
-
-@required
-
-// Sent to the delegate when payment authorization is finished.  This may occur when
-// the user cancels the request, or after the PKPaymentAuthorizationStatus parameter of the
-// paymentAuthorizationViewController:didAuthorizePayment:completion: has been shown to the user.
-//
-// The delegate is responsible for dismissing the view controller in this method.
-- (void)paymentAuthorizationViewControllerDidFinish:(PKPaymentAuthorizationViewController *)controller;
-
-@optional
-
-// Sent to the delegate after the user has acted on the payment request.  The application
-// should inspect the payment to determine whether the payment request was authorized.
-//
-// If the application requested a shipping address then the full addresses is now part of the payment.
-//
-// The delegate must call completion with an appropriate authorization status, as may be determined
-// by submitting the payment credential to a processing gateway for payment authorization.
-- (void)paymentAuthorizationViewController:(PKPaymentAuthorizationViewController *)controller
-                       didAuthorizePayment:(PKPayment *)payment
-                                   handler:(void (^)(PKPaymentAuthorizationResult *result))completion API_AVAILABLE(ios(11.0), watchos(4.0));
-
-// Sent to the delegate before the payment is authorized, but after the user has authenticated using
-// passcode or Touch ID. Optional.
-- (void)paymentAuthorizationViewControllerWillAuthorizePayment:(PKPaymentAuthorizationViewController *)controller API_AVAILABLE(ios(8.3), watchos(3.0));
-
-
-// Sent when the user has selected a new shipping method.  The delegate should determine
-// shipping costs based on the shipping method and either the shipping address supplied in the original
-// PKPaymentRequest or the address fragment provided by the last call to paymentAuthorizationViewController:
-// didSelectShippingAddress:completion:.
-//
-// The delegate must invoke the completion block with an updated array of PKPaymentSummaryItem objects.
-//
-// The delegate will receive no further callbacks except paymentAuthorizationViewControllerDidFinish:
-// until it has invoked the completion block.
-- (void)paymentAuthorizationViewController:(PKPaymentAuthorizationViewController *)controller
-                   didSelectShippingMethod:(PKShippingMethod *)shippingMethod
-                                   handler:(void (^)(PKPaymentRequestShippingMethodUpdate *update))completion API_AVAILABLE(ios(11.0), watchos(4.0));
-
-// Sent when the user has selected a new shipping address.  The delegate should inspect the
-// address and must invoke the completion block with an updated array of PKPaymentSummaryItem objects.
-//
-// The delegate will receive no further callbacks except paymentAuthorizationViewControllerDidFinish:
-// until it has invoked the completion block.
-
-- (void)paymentAuthorizationViewController:(PKPaymentAuthorizationViewController *)controller
-                  didSelectShippingContact:(PKContact *)contact
-                                   handler:(void (^)(PKPaymentRequestShippingContactUpdate *update))completion API_AVAILABLE(ios(11.0), watchos(4.0));
-
-// Sent when the user has selected a new payment card.  Use this delegate callback if you need to
-// update the summary items in response to the card type changing (for example, applying credit card surcharges)
-//
-// The delegate will receive no further callbacks except paymentAuthorizationViewControllerDidFinish:
-// until it has invoked the completion block.
-
-- (void)paymentAuthorizationViewController:(PKPaymentAuthorizationViewController *)controller
-                    didSelectPaymentMethod:(PKPaymentMethod *)paymentMethod
-                                   handler:(void (^)(PKPaymentRequestPaymentMethodUpdate *update))completion API_AVAILABLE(ios(11.0), watchos(4.0));
-
-// Deprecated delegate methods
-// These methods are deprecated. Please migrate away from them to their replacements.
-- (void)paymentAuthorizationViewController:(PKPaymentAuthorizationViewController *)controller
-                       didAuthorizePayment:(PKPayment *)payment
-                                completion:(void (^)(PKPaymentAuthorizationStatus status))completion API_DEPRECATED("Use paymentAuthorizationViewController:didAuthorizePayment:handler: instead to provide more granular errors", ios(8.0, 11.0));
-
-- (void)paymentAuthorizationViewController:(PKPaymentAuthorizationViewController *)controller
-                   didSelectShippingMethod:(PKShippingMethod *)shippingMethod
-                                completion:(void (^)(PKPaymentAuthorizationStatus status, NSArray<PKPaymentSummaryItem *> *summaryItems))completion API_DEPRECATED("Use paymentAuthorizationViewController:didSelectShippingMethod:handler: instead to provide more granular errors", ios(8.0, 11.0));
-
-#if !TARGET_OS_MACCATALYST
-- (void)paymentAuthorizationViewController:(PKPaymentAuthorizationViewController *)controller
-                  didSelectShippingAddress:(ABRecordRef)address
-                                completion:(void (^)(PKPaymentAuthorizationStatus status, NSArray<PKShippingMethod *> *shippingMethods,
-                                                     NSArray<PKPaymentSummaryItem *> *summaryItems))completion API_DEPRECATED("ABRecordRef has been deprecated. Please migrate away from this delegate callback as soon as possible.", ios(8.0, 9.0));
-#endif
-
-- (void)paymentAuthorizationViewController:(PKPaymentAuthorizationViewController *)controller
-                  didSelectShippingContact:(PKContact *)contact
-                                completion:(void (^)(PKPaymentAuthorizationStatus status, NSArray<PKShippingMethod *> *shippingMethods,
-                                                     NSArray<PKPaymentSummaryItem *> *summaryItems))completion API_DEPRECATED("Use paymentAuthorizationViewController:didSelectShippingContact:handler: instead to provide more granular errors", ios(9.0, 11.0));
-
-- (void)paymentAuthorizationViewController:(PKPaymentAuthorizationViewController *)controller
-                    didSelectPaymentMethod:(PKPaymentMethod *)paymentMethod
-                                completion:(void (^)(NSArray<PKPaymentSummaryItem *> *summaryItems))completion API_DEPRECATED("Use paymentAuthorizationViewController:didSelectPaymentMethod:handler: instead to provide more granular errors", ios(9.0, 11.0));
-
-@end
-
 // PKPaymentAuthorizationViewController prompts the user to authorize a PKPaymentRequest, funding the
 // payment amount with a valid payment card.
 #if TARGET_OS_IPHONE
 API_AVAILABLE(ios(8.0))
 @interface PKPaymentAuthorizationViewController : UIViewController
 #else
-NS_CLASS_AVAILABLE_MAC(10_12)
+NS_CLASS_AVAILABLE_MAC(10_16)
 @interface PKPaymentAuthorizationViewController : NSViewController
 #endif
 
@@ -149,7 +61,7 @@
 
 // Determine whether this device can process payments using the specified networks and capabilities bitmask
 // See -canMakePaymentsUsingNetworks:
-+ (BOOL)canMakePaymentsUsingNetworks:(NSArray<PKPaymentNetwork> *)supportedNetworks capabilities:(PKMerchantCapability)capabilties API_AVAILABLE(ios(9.0));
++ (BOOL)canMakePaymentsUsingNetworks:(NSArray<PKPaymentNetwork> *)supportedNetworks capabilities:(PKMerchantCapability)capabilties API_AVAILABLE(macos(10.16), ios(9.0));
 
 // The view controller's delegate.
 @property (nonatomic, weak, nullable) id<PKPaymentAuthorizationViewControllerDelegate> delegate;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationViewControllerDelegate.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationViewControllerDelegate.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationViewControllerDelegate.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationViewControllerDelegate.h	2020-06-18 10:42:44.000000000 -0400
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
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentButton.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentButton.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentButton.h	2020-05-02 22:39:07.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentButton.h	2020-06-18 10:42:44.000000000 -0400
@@ -4,26 +4,34 @@
 //  Copyright © 2014 Apple, Inc. All rights reserved.
 //
 
-#if TARGET_OS_IPHONE
+#import <TargetConditionals.h>
 
+#if TARGET_OS_IPHONE
 #import <UIKit/UIKit.h>
+#else
+#import <AppKit/AppKit.h>
+#endif
+
 #import <PassKit/PKConstants.h>
 NS_ASSUME_NONNULL_BEGIN
 
 // PKPaymentButton vends a number of Apple Pay related buttons for use inside of your app
 // These buttons can be used to prompt the user to pay with Apple Pay, or set up cards for payment
 // Refer to the Apple Pay developer documentation for more information on how to use this class
-API_AVAILABLE(ios(8.3))
+API_AVAILABLE(macos(10.16), ios(8.3))
+
+#if TARGET_OS_IPHONE
 @interface PKPaymentButton : UIButton
+#else
+@interface PKPaymentButton : NSButton
+#endif
 
 + (instancetype)buttonWithType:(PKPaymentButtonType)buttonType style:(PKPaymentButtonStyle)buttonStyle;
 
-- (instancetype)initWithPaymentButtonType:(PKPaymentButtonType)type paymentButtonStyle:(PKPaymentButtonStyle)style API_AVAILABLE(ios(9.0)) NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithPaymentButtonType:(PKPaymentButtonType)type paymentButtonStyle:(PKPaymentButtonStyle)style API_AVAILABLE(macos(10.16), ios(9.0)) NS_DESIGNATED_INITIALIZER;
 
-@property (nonatomic, assign) CGFloat cornerRadius API_AVAILABLE(ios(12.0));
+@property (nonatomic, assign) CGFloat cornerRadius API_AVAILABLE(macos(10.16), ios(12.0));
 
 @end
 
 NS_ASSUME_NONNULL_END
-
-#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentInformationEventExtension.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentInformationEventExtension.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentInformationEventExtension.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentInformationEventExtension.h	2020-06-18 10:42:44.000000000 -0400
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
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentMerchantSession.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentMerchantSession.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentMerchantSession.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentMerchantSession.h	2020-06-18 10:42:44.000000000 -0400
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
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentMethod.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentMethod.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentMethod.h	2020-05-02 22:39:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentMethod.h	2020-06-18 10:42:44.000000000 -0400
@@ -15,16 +15,16 @@
 @class PKSecureElementPass;
 
 NS_ASSUME_NONNULL_BEGIN
-API_AVAILABLE(ios(9.0), watchos(3.0))
+API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0))
 @interface PKPaymentMethod : NSObject
 
 typedef NS_ENUM(NSUInteger, PKPaymentMethodType) {
-    PKPaymentMethodTypeUnknown = 0,
-    PKPaymentMethodTypeDebit,
-    PKPaymentMethodTypeCredit,
-    PKPaymentMethodTypePrepaid,
-    PKPaymentMethodTypeStore
-} API_AVAILABLE(ios(9.0), watchos(3.0));
+    PKPaymentMethodTypeUnknown  = 0,
+    PKPaymentMethodTypeDebit    = 1,
+    PKPaymentMethodTypeCredit   = 2,
+    PKPaymentMethodTypePrepaid  = 3,
+    PKPaymentMethodTypeStore    = 4
+} API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
 
 // A string describing the instrument that's suitable for display
 // This property will be nil prior to the user authorizing the payment
@@ -38,11 +38,11 @@
 @property (nonatomic, readonly) PKPaymentMethodType type;
 
 // The payment pass - will only be provided if your app is entitled to view the pass in question
-@property (nonatomic, copy, readonly, nullable) PKPaymentPass *paymentPass API_DEPRECATED("Use -[PKPass secureElementPass] instead", macos(10.12, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), watchos(3.0, API_TO_BE_DEPRECATED));
-@property (nonatomic, copy, readonly, nullable) PKSecureElementPass *secureElementPass API_AVAILABLE(ios(13.4), macos(10.15.4), watchos(6.2));
+@property (nonatomic, copy, readonly, nullable) PKPaymentPass *paymentPass API_DEPRECATED("Use -[PKPass secureElementPass] instead", macos(10.16, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), watchos(3.0, API_TO_BE_DEPRECATED));
+@property (nonatomic, copy, readonly, nullable) PKSecureElementPass *secureElementPass API_AVAILABLE(ios(13.4), macos(10.16), watchos(6.2));
 
 // A partially redacted billing address. Only available if no shipping address info was requested.
-@property (nonatomic, copy, readonly, nullable) CNContact *billingAddress API_AVAILABLE(ios(13.0), watchos(6.0));
+@property (nonatomic, copy, readonly, nullable) CNContact *billingAddress API_AVAILABLE(ios(13.0), macos(10.16), watchos(6.0));
 
 @end
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentPass.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentPass.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentPass.h	2020-05-02 22:39:07.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentPass.h	2020-06-18 10:42:44.000000000 -0400
@@ -18,12 +18,12 @@
     PKPaymentPassActivationStateActivating,
     PKPaymentPassActivationStateSuspended,
     PKPaymentPassActivationStateDeactivated
-} API_DEPRECATED("Use PKSecureElementPassActivationState instead", macos(10.12, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), watchos(3.0, API_TO_BE_DEPRECATED));
+} API_DEPRECATED("Use PKSecureElementPassActivationState instead", macos(10.16, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), watchos(3.0, API_TO_BE_DEPRECATED));
 
-API_AVAILABLE(ios(8.0), watchos(3.0))
+API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0))
 @interface PKPaymentPass : PKSecureElementPass
 
-@property (nonatomic, readonly) PKPaymentPassActivationState activationState API_DEPRECATED("Use [PKSecureElementPass passActivationState] instead", macos(10.12, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), watchos(3.0, API_TO_BE_DEPRECATED));
+@property (nonatomic, readonly) PKPaymentPassActivationState activationState API_DEPRECATED("Use [PKSecureElementPass passActivationState] instead", macos(10.16, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), watchos(3.0, API_TO_BE_DEPRECATED));
 
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentRequest.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentRequest.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentRequest.h	2020-03-09 19:13:30.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentRequest.h	2020-06-18 10:41:24.000000000 -0400
@@ -23,16 +23,16 @@
 typedef NS_OPTIONS(NSUInteger, PKMerchantCapability) {
     PKMerchantCapability3DS                                  = 1UL << 0,   // Merchant supports 3DS
     PKMerchantCapabilityEMV                                  = 1UL << 1,   // Merchant supports EMV
-    PKMerchantCapabilityCredit NS_ENUM_AVAILABLE_IOS(9_0) = 1UL << 2,   // Merchant supports credit
-    PKMerchantCapabilityDebit  NS_ENUM_AVAILABLE_IOS(9_0) = 1UL << 3    // Merchant supports debit
-} API_AVAILABLE(ios(8.0), watchos(3.0));
+    PKMerchantCapabilityCredit NS_ENUM_AVAILABLE(10_16, 9_0) = 1UL << 2,   // Merchant supports credit
+    PKMerchantCapabilityDebit  NS_ENUM_AVAILABLE(10_16, 9_0) = 1UL << 3    // Merchant supports debit
+} API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0));
 
 typedef NS_OPTIONS(NSUInteger, PKAddressField) {
     PKAddressFieldNone                               = 0UL,      // No address fields required.
     PKAddressFieldPostalAddress                      = 1UL << 0, // Full street address including name, street, city, state/province, postal code, country.
     PKAddressFieldPhone                              = 1UL << 1,
     PKAddressFieldEmail                              = 1UL << 2,
-    PKAddressFieldName NS_ENUM_AVAILABLE_IOS(8_3) = 1UL << 3,
+    PKAddressFieldName NS_ENUM_AVAILABLE(10_16, 8_3) = 1UL << 3,
     PKAddressFieldAll                                = (PKAddressFieldPostalAddress|PKAddressFieldPhone|PKAddressFieldEmail|PKAddressFieldName)
 } API_DEPRECATED("Use PKContactField and -requiredShippingContactFields / -requiredBillingContactFields", ios(8.0, 11.0), watchos(3.0, 4.0));
 
@@ -41,19 +41,19 @@
     PKShippingTypeDelivery,
     PKShippingTypeStorePickup,
     PKShippingTypeServicePickup
-}  API_AVAILABLE(ios(8.3), watchos(3.0));
+}  API_AVAILABLE(macos(10.16), ios(8.3), watchos(3.0));
 
 typedef NS_ENUM(NSUInteger, PKPaymentSummaryItemType) {
     PKPaymentSummaryItemTypeFinal,      // The payment summary item's amount is known to be correct
     PKPaymentSummaryItemTypePending     // The payment summary item's amount is estimated or unknown - e.g, a taxi fare
-}  API_AVAILABLE(ios(9.0), watchos(3.0));
+}  API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
 
 // PKPaymentSummaryItem Defines a line-item for a payment such as tax, shipping, or discount.
-API_AVAILABLE(ios(8.0), watchos(3.0))
+API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0))
 @interface PKPaymentSummaryItem : NSObject
 
 + (instancetype)summaryItemWithLabel:(NSString *)label amount:(NSDecimalNumber *)amount;
-+ (instancetype)summaryItemWithLabel:(NSString *)label amount:(NSDecimalNumber *)amount type:(PKPaymentSummaryItemType)type API_AVAILABLE(ios(9.0), watchos(3.0));
++ (instancetype)summaryItemWithLabel:(NSString *)label amount:(NSDecimalNumber *)amount type:(PKPaymentSummaryItemType)type API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
 
 // A short localized description of the item, e.g. "Tax" or "Gift Card".
 @property (nonatomic, copy) NSString *label;
@@ -64,12 +64,12 @@
 
 // Defaults to PKPaymentSummaryItemTypeFinal
 // Set to PKPaymentSummaryItemTypePending if the amount of the item is not known at this time
-@property (nonatomic, assign) PKPaymentSummaryItemType type API_AVAILABLE(ios(9.0), watchos(3.0));
+@property (nonatomic, assign) PKPaymentSummaryItemType type API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
 
 @end
 
 // Defines a shipping method for delivering physical goods.
-API_AVAILABLE(ios(8.0), watchos(3.0))
+API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0))
 @interface PKShippingMethod : PKPaymentSummaryItem
 
 // Application-defined unique identifier for this shipping method.  The application will receive this
@@ -85,28 +85,28 @@
 // PKPaymentRequest defines an application's request to produce a payment instrument for the
 // purchase of goods and services. It encapsulates information about the selling party's payment
 // processing capabilities, an amount to pay, and the currency code.
-API_AVAILABLE(ios(8.0), watchos(3.0))
+API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0))
 @interface PKPaymentRequest : NSObject
 
 // The payment networks and platforms supported for in-app payment
-+ (NSArray<PKPaymentNetwork> *)availableNetworks API_AVAILABLE(ios(10.0), watchos(3.0));
++ (NSArray<PKPaymentNetwork> *)availableNetworks API_AVAILABLE(macos(10.16), ios(10.0), watchos(3.0));
 
 // Convenience method to create a payment contact error with the supplied field
 // You may optionally provide a localized description to be displayed to the user.
 // Available display space for descriptions may be limited, so you should keep your messages concise
 + (NSError *)paymentContactInvalidErrorWithContactField:(PKContactField)field
-                                   localizedDescription:(nullable NSString *)localizedDescription API_AVAILABLE(ios(11.0), watchos(4.0));
+                                   localizedDescription:(nullable NSString *)localizedDescription API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
 
 // Convenience method to create a payment shipping address error with the supplied CNPostalAddressKey and description
 + (NSError *)paymentShippingAddressInvalidErrorWithKey:(NSString *)postalAddressKey
-                                  localizedDescription:(nullable NSString *)localizedDescription API_AVAILABLE(ios(11.0), watchos(4.0));
+                                  localizedDescription:(nullable NSString *)localizedDescription API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
 
 // Convenience method to create a payment billing address error with the supplied CNPostalAddressKey and description
 + (NSError *)paymentBillingAddressInvalidErrorWithKey:(NSString *)postalAddressKey
-                                 localizedDescription:(nullable NSString *)localizedDescription API_AVAILABLE(ios(11.0), watchos(4.0));
+                                 localizedDescription:(nullable NSString *)localizedDescription API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
 
 // Convenience method to create a payment shipping address service error with the supplied description
-+ (NSError *)paymentShippingAddressUnserviceableErrorWithLocalizedDescription:(nullable NSString *)localizedDescription API_AVAILABLE(ios(11.0), watchos(4.0));
++ (NSError *)paymentShippingAddressUnserviceableErrorWithLocalizedDescription:(nullable NSString *)localizedDescription API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
 
 // Identifies the merchant, as previously agreed with Apple.  Must match one of the merchant
 // identifiers in the application's entitlement.
@@ -131,32 +131,32 @@
 
 // Indicates which billing contact fields the merchant requires in order to process a transaction.
 // Currently only postal address may be requested for billing contact. For all other fields use -requiredShippingContactFields
-@property (nonatomic, strong) NSSet<PKContactField> *requiredBillingContactFields API_AVAILABLE(ios(11.0), watchos(4.0));
+@property (nonatomic, strong) NSSet<PKContactField> *requiredBillingContactFields API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
 
 // Indicates which billing address fields are required. The default is PKAddressFieldNone.
 // This property is deprecated and should not be used.
 @property (nonatomic, assign) PKAddressField requiredBillingAddressFields API_DEPRECATED_WITH_REPLACEMENT("requiredBillingContactFields", ios(8.0, 11.0), watchos(2.0, 4.0));
 
 // If the merchant already has a billing address on file, set it here.
-@property (nonatomic, strong, nullable) PKContact *billingContact API_AVAILABLE(ios(9.0), watchos(3.0));
+@property (nonatomic, strong, nullable) PKContact *billingContact API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
 
 // Indicates which shipping contact fields the merchant requires in order to process a transactions
 //
-@property (nonatomic, strong) NSSet<PKContactField> *requiredShippingContactFields API_AVAILABLE(ios(11.0), watchos(4.0));
+@property (nonatomic, strong) NSSet<PKContactField> *requiredShippingContactFields API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
 
 // Indicates which shipping address fields are required. The default is PKAddressFieldNone.
 // This property is deprecated and should not be used
 @property (nonatomic, assign) PKAddressField requiredShippingAddressFields API_DEPRECATED_WITH_REPLACEMENT("requiredShippingContactFields", ios(8.0, 11.0), watchos(2.0, 4.0));
 
 // If the merchant already has a shipping address on file, set it here.
-@property (nonatomic, strong, nullable) PKContact *shippingContact API_AVAILABLE(ios(9.0), watchos(3.0));
+@property (nonatomic, strong, nullable) PKContact *shippingContact API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
 
 // Shipping methods supported by the merchant.
 @property (nonatomic, copy, nullable) NSArray<PKShippingMethod *> *shippingMethods;
 
 // Indicates the display mode for the shipping (e.g, "Pick Up", "Ship To", "Deliver To"). Localized.
 // The default is PKShippingTypeShipping
-@property (nonatomic, assign) PKShippingType shippingType API_AVAILABLE(ios(8.3), watchos(3.0));
+@property (nonatomic, assign) PKShippingType shippingType API_AVAILABLE(macos(10.16), ios(8.3), watchos(3.0));
 
 // Optional merchant-supplied information about the payment request.  Examples of this are an order
 // or cart identifier.  It will be signed and included in the resulting PKPaymentToken.
@@ -164,7 +164,7 @@
 
 // Set of two-letter ISO 3166 country codes. When provided will filter the selectable payment passes to those
 // issued in the supported countries.
-@property (nonatomic, copy, nullable) NSSet<NSString *> *supportedCountries API_AVAILABLE(ios(11.0), watchos(4.0));
+@property (nonatomic, copy, nullable) NSSet<NSString *> *supportedCountries API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0));
 
 #if TARGET_OS_IOS && !TARGET_OS_MACCATALYST
 // These properties have been deprecated and should not be used.
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentRequestStatus.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentRequestStatus.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentRequestStatus.h	2020-05-02 22:39:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentRequestStatus.h	2020-06-18 10:42:44.000000000 -0400
@@ -11,8 +11,9 @@
 
 @class PKShippingMethod;
 @class PKPaymentSummaryItem;
+@class PKPaymentMerchantSession;
 
-API_AVAILABLE(ios(11.0), watchos(4.0))
+API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0))
 @interface PKPaymentAuthorizationResult : NSObject
 
 - (instancetype)initWithStatus:(PKPaymentAuthorizationStatus)status
@@ -28,7 +29,7 @@
 
 @end
 
-API_AVAILABLE(ios(11.0), watchos(4.0))
+API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0))
 @interface PKPaymentRequestUpdate : NSObject
 
 - (instancetype)initWithPaymentSummaryItems:(NSArray<PKPaymentSummaryItem *> *)paymentSummaryItems NS_DESIGNATED_INITIALIZER;
@@ -43,7 +44,7 @@
 
 @end
 
-API_AVAILABLE(ios(11.0), watchos(4.0))
+API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0))
 @interface PKPaymentRequestShippingContactUpdate : PKPaymentRequestUpdate
 
 // You may optionally supply errors here. 
@@ -57,12 +58,12 @@
 
 @end
 
-API_AVAILABLE(ios(11.0), watchos(4.0))
+API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0))
 @interface PKPaymentRequestShippingMethodUpdate : PKPaymentRequestUpdate
 
 @end
 
-API_AVAILABLE(ios(11.0), watchos(4.0))
+API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0))
 @interface PKPaymentRequestPaymentMethodUpdate : PKPaymentRequestUpdate
 
 // You may optionally supply errors here.
@@ -73,4 +74,15 @@
 @property (null_resettable, nonatomic, copy) NSArray<NSError *> *errors;
 @end
 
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
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentToken.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentToken.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentToken.h	2020-05-02 22:39:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentToken.h	2020-06-18 10:42:44.000000000 -0400
@@ -8,13 +8,14 @@
 
 @class PKPaymentMethod;
 
-// Contains the user's payment credentials, encrypted to the merchant.
 NS_ASSUME_NONNULL_BEGIN
-API_AVAILABLE(ios(8.0), watchos(3.0))
+
+// Contains the user's payment credentials, encrypted to the merchant.
+API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0))
 @interface PKPaymentToken : NSObject
 
 // Describes the properties of the underlying payment instrument selected to fund the payment
-@property (nonatomic, strong, readonly) PKPaymentMethod *paymentMethod API_AVAILABLE(ios(9.0), watchos(3.0));
+@property (nonatomic, strong, readonly) PKPaymentMethod *paymentMethod API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
 
 // A string that describes the payment instrument the user has selected to fund the payment.
 // Suitable for display, e.g. "Amex 1234".
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKSecureElementPass.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKSecureElementPass.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKSecureElementPass.h	2020-05-02 22:39:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKSecureElementPass.h	2020-06-18 10:42:44.000000000 -0400
@@ -18,9 +18,9 @@
     PKSecureElementPassActivationStateActivating,
     PKSecureElementPassActivationStateSuspended,
     PKSecureElementPassActivationStateDeactivated,
-} NS_SWIFT_NAME(PKSecureElementPass.PassActivationState) API_AVAILABLE(macos(10.15.4), ios(13.4), watchos(6.2));
+} NS_SWIFT_NAME(PKSecureElementPass.PassActivationState) API_AVAILABLE(macos(10.16), ios(13.4), watchos(6.2));
 
-API_AVAILABLE(macos(10.15.4), ios(13.4), watchos(6.2))
+API_AVAILABLE(macos(10.16), ios(13.4), watchos(6.2))
 @interface PKSecureElementPass : PKPass
 
 @property (nonatomic, copy, readonly) NSString *primaryAccountIdentifier;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.h	2020-05-02 22:39:07.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.h	2020-06-18 10:42:44.000000000 -0400
@@ -53,6 +53,9 @@
 #if __has_include(<PassKit/PKAddPassesViewController.h>)
 #import <PassKit/PKAddPassesViewController.h>
 #endif
+#if __has_include(<PassKit/PKAddPaymentPassRequest.h>)
+#import <PassKit/PKAddPaymentPassRequest.h>
+#endif
 #if __has_include(<PassKit/PKAddPaymentPassViewController.h>)
 #import <PassKit/PKAddPaymentPassViewController.h>
 #endif
@@ -65,4 +68,40 @@
 #if __has_include(<PassKit/PKDisbursementAuthorizationController.h>)
 #import <PassKit/PKDisbursementAuthorizationController.h>
 #endif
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
 #endif // TARGET_OS_IPHONE || TARGET_OS_OSX

```