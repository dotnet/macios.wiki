# PassKit.framework
https://github.com/xamarin/xamarin-macios/pull/9218

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddShareablePassConfiguration.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddShareablePassConfiguration.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddShareablePassConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddShareablePassConfiguration.h	2020-07-17 06:22:42.000000000 -0400
@@ -0,0 +1,55 @@
+//
+//  PKAddShareablePassConfiguration.h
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
+@interface PKShareablePassMetadata : NSObject
+
+- (nullable instancetype)initWithProvisioningCredentialIdentifier:(NSString *)credentialIdentifier
+                                      cardConfigurationIdentifier:(NSString *)cardConfigurationIdentifier
+                                        sharingInstanceIdentifier:(NSString *)sharingInstanceIdentifier
+                                               passThumbnailImage:(CGImageRef)passThumbnailImage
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
+typedef NS_ENUM(NSUInteger, PKAddShareablePassConfigurationPrimaryAction) {
+    PKAddShareablePassConfigurationPrimaryActionAdd,
+    PKAddShareablePassConfigurationPrimaryActionShare
+} API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos);
+
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos)
+@interface PKAddShareablePassConfiguration : PKAddSecureElementPassConfiguration
+
++ (void)configurationForPassMetadata:(NSArray<PKShareablePassMetadata *> *)credentialsMetadata
+        provisioningPolicyIdentifier:(NSString *)provisioningPolicyIdentifier
+                       primaryAction:(PKAddShareablePassConfigurationPrimaryAction)action
+                          completion:(void(^)(PKAddShareablePassConfiguration * _Nullable shareableCredentialConfiguration, NSError * _Nullable error))completion;
+
+@property (nonatomic, readonly) PKAddShareablePassConfigurationPrimaryAction primaryAction;
+@property (nonatomic, strong, readonly) NSArray<PKShareablePassMetadata *> *credentialsMetadata;
+@property (nonatomic, strong, readonly) NSString *provisioningPolicyIdentifier;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddTicketConfiguration.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddTicketConfiguration.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddTicketConfiguration.h	2020-06-18 00:29:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddTicketConfiguration.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,56 +0,0 @@
-//
-//  PKAddTicketConfiguration.h
-//  PassKit
-//
-//  Copyright © 2020 Apple, Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-#import <CoreGraphics/CGImage.h>
-
-#import <PassKit/PKAddSecureElementPassConfiguration.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos)
-@interface PKTicketMetadata : NSObject
-
-- (nullable instancetype)initWithProvisioningCredentialIdentifier:(NSString *)credentialIdentifier
-                                      cardConfigurationIdentifier:(NSString *)cardConfigurationIdentifier
-                                        sharingInstanceIdentifier:(NSString *)sharingInstanceIdentifier
-                                               passThumbnailImage:(nullable CGImageRef)passThumbnailImage
-                                                 ownerDisplayName:(NSString *)ownerDisplayName
-                                             localizedDescription:(NSString *)localizedDescription;
-
-@property (nonatomic, strong, readonly) NSString *credentialIdentifier;
-@property (nonatomic, strong, readonly) NSString *cardConfigurationIdentifier;
-@property (nonatomic, strong, readonly) NSString *sharingInstanceIdentifier;
-
-@property (nonatomic, readonly) CGImageRef passThumbnailImage CF_RETURNS_NOT_RETAINED;
-
-@property (nonatomic, strong, readonly) NSString *localizedDescription;
-@property (nonatomic, strong, readonly) NSString *ownerDisplayName;
-
-@end
-
-typedef NS_ENUM(NSUInteger, PKAddTicketConfigurationPrimaryAction) {
-    PKAddTicketConfigurationPrimaryActionAdd,
-    PKAddTicketConfigurationPrimaryActionShare
-} API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos);
-
-API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos)
-@interface PKAddTicketConfiguration : PKAddSecureElementPassConfiguration
-
-- (instancetype)initWithPrimaryAction:(PKAddTicketConfigurationPrimaryAction)action
-                      ticketsMetadata:(NSArray<PKTicketMetadata *> *)metadata
-         provisioningPolicyIdentifier:(NSString *)policyIdentifier;
-
-- (void)preflightWithCompletion:(void (^)(BOOL))completion;
-
-@property (nonatomic, readonly) PKAddTicketConfigurationPrimaryAction primaryAction;
-@property (nonatomic, strong, readonly) NSArray<PKTicketMetadata *> *ticketsMetadata;
-@property (nonatomic, strong, readonly) NSString *provisioningPolicyIdentifier;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKConstants.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKConstants.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKConstants.h	2020-07-06 00:32:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKConstants.h	2020-07-17 06:22:40.000000000 -0400
@@ -15,34 +15,34 @@
 extern PKEncryptionScheme const PKEncryptionSchemeRSA_V2 API_AVAILABLE(ios(10.0));
 
 typedef NSString * PKPaymentNetwork NS_EXTENSIBLE_STRING_ENUM;
-extern PKPaymentNetwork const PKPaymentNetworkAmex API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0));
-extern PKPaymentNetwork const PKPaymentNetworkCarteBancaire API_DEPRECATED("Use PKPaymentNetworkCartesBancaires instead.", macos(10.13, 10.16), ios(10.3, 11.0), watchos(3.2, 4.0));
-extern PKPaymentNetwork const PKPaymentNetworkCarteBancaires API_DEPRECATED("Use PKPaymentNetworkCartesBancaires instead.", macos(10.13, 10.16), ios(11.0, 11.2), watchos(4.0, 4.2));
-extern PKPaymentNetwork const PKPaymentNetworkCartesBancaires API_AVAILABLE(macos(10.16), ios(11.2), watchos(4.2));
-extern PKPaymentNetwork const PKPaymentNetworkChinaUnionPay API_AVAILABLE(macos(10.16), ios(9.2), watchos(3.0));
-extern PKPaymentNetwork const PKPaymentNetworkDiscover API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
-extern PKPaymentNetwork const PKPaymentNetworkEftpos API_AVAILABLE(macos(10.16), ios(12.0), watchos(5.0));
-extern PKPaymentNetwork const PKPaymentNetworkElectron API_AVAILABLE(macos(10.16), ios(12.0), watchos(5.0));
-extern PKPaymentNetwork const PKPaymentNetworkElo API_AVAILABLE(macos(10.16), ios(12.1.1), watchos(5.1.2));
-extern PKPaymentNetwork const PKPaymentNetworkIDCredit API_AVAILABLE(macos(10.16), ios(10.3), watchos(3.2));
-extern PKPaymentNetwork const PKPaymentNetworkInterac API_AVAILABLE(macos(10.16), ios(9.2), watchos(3.0));
-extern PKPaymentNetwork const PKPaymentNetworkJCB API_AVAILABLE(macos(10.16), ios(10.1), watchos(3.1));
-extern PKPaymentNetwork const PKPaymentNetworkMada API_AVAILABLE(macos(10.16), ios(12.1.1), watchos(5.1.2));
-extern PKPaymentNetwork const PKPaymentNetworkMaestro API_AVAILABLE(macos(10.16), ios(12.0), watchos(5.0));
-extern PKPaymentNetwork const PKPaymentNetworkMasterCard API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0));
-extern PKPaymentNetwork const PKPaymentNetworkPrivateLabel API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
-extern PKPaymentNetwork const PKPaymentNetworkQuicPay API_AVAILABLE(macos(10.16), ios(10.3), watchos(3.2));
-extern PKPaymentNetwork const PKPaymentNetworkSuica API_AVAILABLE(macos(10.16), ios(10.1), watchos(3.1));
-extern PKPaymentNetwork const PKPaymentNetworkVisa API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0));
-extern PKPaymentNetwork const PKPaymentNetworkVPay API_AVAILABLE(macos(10.16), ios(12.0), watchos(5.0));
-extern PKPaymentNetwork const PKPaymentNetworkAlipay API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0));
+extern PKPaymentNetwork const PKPaymentNetworkAmex API_AVAILABLE(macos(11.0), ios(8.0), watchos(3.0));
+extern PKPaymentNetwork const PKPaymentNetworkCarteBancaire API_DEPRECATED("Use PKPaymentNetworkCartesBancaires instead.", macos(10.13, 11.0), ios(10.3, 11.0), watchos(3.2, 4.0));
+extern PKPaymentNetwork const PKPaymentNetworkCarteBancaires API_DEPRECATED("Use PKPaymentNetworkCartesBancaires instead.", macos(10.13, 11.0), ios(11.0, 11.2), watchos(4.0, 4.2));
+extern PKPaymentNetwork const PKPaymentNetworkCartesBancaires API_AVAILABLE(macos(11.0), ios(11.2), watchos(4.2));
+extern PKPaymentNetwork const PKPaymentNetworkChinaUnionPay API_AVAILABLE(macos(11.0), ios(9.2), watchos(3.0));
+extern PKPaymentNetwork const PKPaymentNetworkDiscover API_AVAILABLE(macos(11.0), ios(9.0), watchos(3.0));
+extern PKPaymentNetwork const PKPaymentNetworkEftpos API_AVAILABLE(macos(11.0), ios(12.0), watchos(5.0));
+extern PKPaymentNetwork const PKPaymentNetworkElectron API_AVAILABLE(macos(11.0), ios(12.0), watchos(5.0));
+extern PKPaymentNetwork const PKPaymentNetworkElo API_AVAILABLE(macos(11.0), ios(12.1.1), watchos(5.1.2));
+extern PKPaymentNetwork const PKPaymentNetworkIDCredit API_AVAILABLE(macos(11.0), ios(10.3), watchos(3.2));
+extern PKPaymentNetwork const PKPaymentNetworkInterac API_AVAILABLE(macos(11.0), ios(9.2), watchos(3.0));
+extern PKPaymentNetwork const PKPaymentNetworkJCB API_AVAILABLE(macos(11.0), ios(10.1), watchos(3.1));
+extern PKPaymentNetwork const PKPaymentNetworkMada API_AVAILABLE(macos(11.0), ios(12.1.1), watchos(5.1.2));
+extern PKPaymentNetwork const PKPaymentNetworkMaestro API_AVAILABLE(macos(11.0), ios(12.0), watchos(5.0));
+extern PKPaymentNetwork const PKPaymentNetworkMasterCard API_AVAILABLE(macos(11.0), ios(8.0), watchos(3.0));
+extern PKPaymentNetwork const PKPaymentNetworkPrivateLabel API_AVAILABLE(macos(11.0), ios(9.0), watchos(3.0));
+extern PKPaymentNetwork const PKPaymentNetworkQuicPay API_AVAILABLE(macos(11.0), ios(10.3), watchos(3.2));
+extern PKPaymentNetwork const PKPaymentNetworkSuica API_AVAILABLE(macos(11.0), ios(10.1), watchos(3.1));
+extern PKPaymentNetwork const PKPaymentNetworkVisa API_AVAILABLE(macos(11.0), ios(8.0), watchos(3.0));
+extern PKPaymentNetwork const PKPaymentNetworkVPay API_AVAILABLE(macos(11.0), ios(12.0), watchos(5.0));
+extern PKPaymentNetwork const PKPaymentNetworkAlipay API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0));
 
 typedef NSString * PKContactField NS_STRING_ENUM;
-extern PKContactField const PKContactFieldPostalAddress API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
-extern PKContactField const PKContactFieldEmailAddress  API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
-extern PKContactField const PKContactFieldPhoneNumber   API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
-extern PKContactField const PKContactFieldName          API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
-extern PKContactField const PKContactFieldPhoneticName  API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+extern PKContactField const PKContactFieldPostalAddress API_AVAILABLE(macos(11.0), ios(11.0), watchos(4.0));
+extern PKContactField const PKContactFieldEmailAddress  API_AVAILABLE(macos(11.0), ios(11.0), watchos(4.0));
+extern PKContactField const PKContactFieldPhoneNumber   API_AVAILABLE(macos(11.0), ios(11.0), watchos(4.0));
+extern PKContactField const PKContactFieldName          API_AVAILABLE(macos(11.0), ios(11.0), watchos(4.0));
+extern PKContactField const PKContactFieldPhoneticName  API_AVAILABLE(macos(11.0), ios(11.0), watchos(4.0));
 
 
 typedef NS_ENUM(NSInteger, PKPaymentAuthorizationStatus) {
@@ -53,35 +53,35 @@
     PKPaymentAuthorizationStatusInvalidShippingPostalAddress API_DEPRECATED("Use PKPaymentAuthorizationResult with PKPaymentAuthorizationStatusFailure and include the result of -paymentShippingAddressInvalidErrorWithKey:localizedDescription: in the errors array.", ios(8.0, 11.0), watchos(3.0, 4.0)), // Supplied postal address is insufficient or otherwise invalid
     PKPaymentAuthorizationStatusInvalidShippingContact API_DEPRECATED("Use PKPaymentAuthorizationResult with PKPaymentAuthorizationStatusFailure and include the result of -paymentContactInvalidErrorWithContactField:localizedDescription: in the errors array.", ios(8.0, 11.0), watchos(3.0, 4.0)), // Supplied contact information is insufficient or otherwise invalid
 
-    PKPaymentAuthorizationStatusPINRequired API_AVAILABLE(macos(10.16), ios(9.2), watchos(3.0)),  // Transaction requires PIN entry.
-    PKPaymentAuthorizationStatusPINIncorrect API_AVAILABLE(macos(10.16), ios(9.2), watchos(3.0)), // PIN was not entered correctly, retry.
-    PKPaymentAuthorizationStatusPINLockout API_AVAILABLE(macos(10.16), ios(9.2), watchos(3.0)),    // PIN retry limit exceeded.
-} API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0));
+    PKPaymentAuthorizationStatusPINRequired API_AVAILABLE(macos(11.0), ios(9.2), watchos(3.0)),  // Transaction requires PIN entry.
+    PKPaymentAuthorizationStatusPINIncorrect API_AVAILABLE(macos(11.0), ios(9.2), watchos(3.0)), // PIN was not entered correctly, retry.
+    PKPaymentAuthorizationStatusPINLockout API_AVAILABLE(macos(11.0), ios(9.2), watchos(3.0)),    // PIN retry limit exceeded.
+} API_AVAILABLE(macos(11.0), ios(8.0), watchos(3.0));
 
 typedef NS_ENUM(NSInteger, PKPaymentButtonStyle) {
     PKPaymentButtonStyleWhite = 0,
     PKPaymentButtonStyleWhiteOutline,
     PKPaymentButtonStyleBlack,
-    PKPaymentButtonStyleAutomatic API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0)) // Automatically switches appearance based on the user interface style
-} API_AVAILABLE(macos(10.16), ios(8.3), watchos(3.0));
+    PKPaymentButtonStyleAutomatic API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0)) // Automatically switches appearance based on the user interface style
+} API_AVAILABLE(macos(11.0), ios(8.3), watchos(3.0));
 
 typedef NS_ENUM(NSInteger, PKPaymentButtonType) {
     PKPaymentButtonTypePlain = 0,
     PKPaymentButtonTypeBuy,
-    PKPaymentButtonTypeSetUp API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0)),
-    PKPaymentButtonTypeInStore API_AVAILABLE(macos(10.16), ios(10.0), watchos(3.0)),
-    PKPaymentButtonTypeDonate  API_AVAILABLE(macos(10.16), ios(10.2), watchos(3.2)),
-    PKPaymentButtonTypeCheckout  API_AVAILABLE(macos(10.16), ios(12.0), watchos(5.0)),
-    PKPaymentButtonTypeBook  API_AVAILABLE(macos(10.16), ios(12.0), watchos(5.0)),
-    PKPaymentButtonTypeSubscribe  API_AVAILABLE(macos(10.16), ios(12.0), watchos(5.0)),
-    PKPaymentButtonTypeReload  API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0)),
-    PKPaymentButtonTypeAddMoney  API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0)),
-    PKPaymentButtonTypeTopUp  API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0)),
-    PKPaymentButtonTypeOrder  API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0)),
-    PKPaymentButtonTypeRent  API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0)),
-    PKPaymentButtonTypeSupport  API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0)),
-    PKPaymentButtonTypeContribute  API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0)),
-    PKPaymentButtonTypeTip  API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0))
-} API_AVAILABLE(macos(10.16), ios(8.3), watchos(3.0));
+    PKPaymentButtonTypeSetUp API_AVAILABLE(macos(11.0), ios(9.0), watchos(3.0)),
+    PKPaymentButtonTypeInStore API_AVAILABLE(macos(11.0), ios(10.0), watchos(3.0)),
+    PKPaymentButtonTypeDonate  API_AVAILABLE(macos(11.0), ios(10.2), watchos(3.2)),
+    PKPaymentButtonTypeCheckout  API_AVAILABLE(macos(11.0), ios(12.0), watchos(5.0)),
+    PKPaymentButtonTypeBook  API_AVAILABLE(macos(11.0), ios(12.0), watchos(5.0)),
+    PKPaymentButtonTypeSubscribe  API_AVAILABLE(macos(11.0), ios(12.0), watchos(5.0)),
+    PKPaymentButtonTypeReload  API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0)),
+    PKPaymentButtonTypeAddMoney  API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0)),
+    PKPaymentButtonTypeTopUp  API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0)),
+    PKPaymentButtonTypeOrder  API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0)),
+    PKPaymentButtonTypeRent  API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0)),
+    PKPaymentButtonTypeSupport  API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0)),
+    PKPaymentButtonTypeContribute  API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0)),
+    PKPaymentButtonTypeTip  API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0))
+} API_AVAILABLE(macos(11.0), ios(8.3), watchos(3.0));
 
 #endif // PKCONSTANTS_H
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPass.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPass.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPass.h	2020-06-18 00:29:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPass.h	2020-07-17 06:22:41.000000000 -0400
@@ -12,11 +12,11 @@
 
 typedef NS_ENUM(NSUInteger, PKPassType) {
     PKPassTypeBarcode,
-    PKPassTypeSecureElement API_AVAILABLE(macos(10.16), ios(13.4), watchos(6.2)),
+    PKPassTypeSecureElement API_AVAILABLE(macos(11.0), ios(13.4), watchos(6.2)),
     PKPassTypePayment API_DEPRECATED("Use PKPassTypeSecureElement instead", macos(10.12, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), watchos(3.0, API_TO_BE_DEPRECATED)) = PKPassTypeSecureElement,
     
     PKPassTypeAny = ~(NSUInteger)0
-} API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0));
+} API_AVAILABLE(macos(11.0), ios(8.0), watchos(3.0));
 
 @class PKPaymentPass;
 @class PKSecureElementPass;
@@ -30,9 +30,9 @@
 
 - (nullable instancetype)initWithData:(NSData *)data error:(NSError **)error;
 
-@property (nonatomic, assign, readonly) PKPassType           passType API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0));
-@property (nonatomic, readonly, nullable) PKPaymentPass      *paymentPass API_DEPRECATED("Use -[PKPass secureElementPass] instead", macos(10.16, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), watchos(3.0, API_TO_BE_DEPRECATED));
-@property (nonatomic, readonly, nullable) PKSecureElementPass *secureElementPass API_AVAILABLE(macos(10.16), ios(13.4), watchos(6.2));
+@property (nonatomic, assign, readonly) PKPassType           passType API_AVAILABLE(macos(11.0), ios(8.0), watchos(3.0));
+@property (nonatomic, readonly, nullable) PKPaymentPass      *paymentPass API_DEPRECATED("Use -[PKPass secureElementPass] instead", macos(11.0, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), watchos(3.0, API_TO_BE_DEPRECATED));
+@property (nonatomic, readonly, nullable) PKSecureElementPass *secureElementPass API_AVAILABLE(macos(11.0), ios(13.4), watchos(6.2));
 
 @property (nonatomic, copy, readonly) NSString               *serialNumber;
 @property (nonatomic, copy, readonly) NSString               *passTypeIdentifier;
@@ -47,12 +47,12 @@
 @property (nonatomic, copy, readonly) NSString               *localizedDescription; // e.g. "SFO -> LHR"
 @property (nonatomic, copy, readonly) NSString               *organizationName; // e.g. "Great Airways"
 @property (nonatomic, copy, readonly, nullable) NSDate       *relevantDate; // may be useful for sorting
-@property (nonatomic, copy, readonly, nullable) NSDictionary *userInfo API_AVAILABLE(macos(10.16), ios(7.0), watchos(3.0));
+@property (nonatomic, copy, readonly, nullable) NSDictionary *userInfo API_AVAILABLE(macos(11.0), ios(7.0), watchos(3.0));
 
 @property (nonatomic, copy, readonly, nullable) NSURL *passURL; // open to view pass in Wallet app
 
-@property (nonatomic, assign, readonly, getter=isRemotePass)   BOOL       remotePass API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
-@property (nonatomic, copy, readonly)                          NSString   *deviceName API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
+@property (nonatomic, assign, readonly, getter=isRemotePass)   BOOL       remotePass API_AVAILABLE(macos(11.0), ios(9.0), watchos(3.0));
+@property (nonatomic, copy, readonly)                          NSString   *deviceName API_AVAILABLE(macos(11.0), ios(9.0), watchos(3.0));
 
 - (nullable id)localizedValueForFieldKey:(NSString *)key; // IBOutlet-like; allows access to field data from pass file format
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPayment.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPayment.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPayment.h	2020-06-18 00:29:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPayment.h	2020-07-17 06:22:42.000000000 -0400
@@ -18,7 +18,7 @@
 // have a PKPaymentToken which contains a payment credential encrypted to the merchant
 // identifier specified in the request, and when requested, the user's shipping address
 // and chosen shipping method.
-API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0))
+API_AVAILABLE(macos(11.0), ios(8.0), watchos(3.0))
 @interface PKPayment : NSObject
 
 // A PKPaymentToken which contains an encrypted payment credential.
@@ -28,7 +28,7 @@
 // constrained to those specified in the requiredBillingAddressFields property of the original
 // PKPaymentRequest object.  This property is only set when the application has set
 // the requiredBillingAddressFields property of the PKPaymentRequest.
-@property (nonatomic, strong, readonly, nullable) PKContact *billingContact API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
+@property (nonatomic, strong, readonly, nullable) PKContact *billingContact API_AVAILABLE(macos(11.0), ios(9.0), watchos(3.0));
 
 #if TARGET_OS_IOS && !TARGET_OS_MACCATALYST
 @property (nonatomic, assign, readonly, nullable) ABRecordRef billingAddress API_DEPRECATED("Use billingContact instead", ios(8.0, 9.0)) __WATCHOS_PROHIBITED;
@@ -38,7 +38,7 @@
 // constrained to those specified in the requiredShippingAddressFields property of the original
 // PKPaymentRequest object.  This property is only set when the application has set
 // the requiredShippingAddressFields property of the PKPaymentRequest.
-@property (nonatomic, strong, readonly, nullable) PKContact *shippingContact API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
+@property (nonatomic, strong, readonly, nullable) PKContact *shippingContact API_AVAILABLE(macos(11.0), ios(9.0), watchos(3.0));
 
 #if TARGET_OS_IOS && !TARGET_OS_MACCATALYST
 @property (nonatomic, assign, readonly, nullable) ABRecordRef shippingAddress API_DEPRECATED("Use shippingContact instead", ios(8.0, 9.0)) __WATCHOS_PROHIBITED;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationController.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationController.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationController.h	2020-07-01 15:13:23.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationController.h	2020-07-17 21:41:26.000000000 -0400
@@ -54,7 +54,7 @@
 // by submitting the payment credential to a processing gateway for payment authorization.
 - (void)paymentAuthorizationController:(PKPaymentAuthorizationController *)controller
                    didAuthorizePayment:(PKPayment *)payment
-                               handler:(void (^)(PKPaymentAuthorizationResult *result))completion API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+                               handler:(void (^)(PKPaymentAuthorizationResult *result))completion API_AVAILABLE(macos(11.0), ios(11.0), watchos(4.0));
 
 - (void)paymentAuthorizationController:(PKPaymentAuthorizationController *)controller
                    didAuthorizePayment:(PKPayment *)payment
@@ -65,7 +65,7 @@
 - (void)paymentAuthorizationControllerWillAuthorizePayment:(PKPaymentAuthorizationController *)controller;
 
 - (void)paymentAuthorizationController:(PKPaymentAuthorizationController *)controller
-       didRequestMerchantSessionUpdate:(void (^)(PKPaymentRequestMerchantSessionUpdate *update))handler API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0));
+       didRequestMerchantSessionUpdate:(void (^)(PKPaymentRequestMerchantSessionUpdate *update))handler API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0));
 
 // Sent when the user has selected a new shipping method.  The delegate should determine
 // shipping costs based on the shipping method and either the shipping address contact in the original
@@ -78,11 +78,11 @@
 // until it has invoked the completion block.
 - (void)paymentAuthorizationController:(PKPaymentAuthorizationController *)controller
                didSelectShippingMethod:(PKShippingMethod *)shippingMethod
-                               handler:(void (^)(PKPaymentRequestShippingMethodUpdate *requestUpdate))completion API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+                               handler:(void (^)(PKPaymentRequestShippingMethodUpdate *requestUpdate))completion API_AVAILABLE(macos(11.0), ios(11.0), watchos(4.0));
 
 - (void)paymentAuthorizationController:(PKPaymentAuthorizationController *)controller
               didSelectShippingContact:(PKContact *)contact
-                               handler:(void (^)(PKPaymentRequestShippingContactUpdate *requestUpdate))completion API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+                               handler:(void (^)(PKPaymentRequestShippingContactUpdate *requestUpdate))completion API_AVAILABLE(macos(11.0), ios(11.0), watchos(4.0));
 
 
 // Sent when the user has selected a new payment card.  Use this delegate callback if you need to
@@ -93,7 +93,7 @@
 
 - (void)paymentAuthorizationController:(PKPaymentAuthorizationController *)controller
                 didSelectPaymentMethod:(PKPaymentMethod *)paymentMethod
-                               handler:(void (^)(PKPaymentRequestPaymentMethodUpdate *requestUpdate))completion API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+                               handler:(void (^)(PKPaymentRequestPaymentMethodUpdate *requestUpdate))completion API_AVAILABLE(macos(11.0), ios(11.0), watchos(4.0));
 
 // These delegate methods are deprecated and have been replaced with new callbacks that allow more granular
 // and comprehensive errors to be surfaced to users
@@ -116,7 +116,7 @@
 
 #if TARGET_OS_OSX
 
-- (nullable NSWindow *)presentationWindowForPaymentAuthorizationController:(PKPaymentAuthorizationController *)controller API_AVAILABLE(macos(10.16));
+- (nullable NSWindow *)presentationWindowForPaymentAuthorizationController:(PKPaymentAuthorizationController *)controller API_AVAILABLE(macos(11.0));
 
 #else // TARGET_OS_IPHONE
 
@@ -128,7 +128,7 @@
 
 // PKPaymentAuthorizationController prompts the user to authorize a PKPaymentRequest, funding the
 // payment amount with a valid payment card.
-API_AVAILABLE(macos(10.16), ios(10.0), watchos(3.0))
+API_AVAILABLE(macos(11.0), ios(10.0), watchos(3.0))
 @interface PKPaymentAuthorizationController : NSObject
 
 // Determine whether this device can process payment requests.
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationViewController.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationViewController.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationViewController.h	2020-06-18 00:29:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationViewController.h	2020-07-17 06:22:41.000000000 -0400
@@ -40,7 +40,7 @@
 API_AVAILABLE(ios(8.0))
 @interface PKPaymentAuthorizationViewController : UIViewController
 #else
-NS_CLASS_AVAILABLE_MAC(10_16)
+NS_CLASS_AVAILABLE_MAC(11_0)
 @interface PKPaymentAuthorizationViewController : NSViewController
 #endif
 
@@ -61,7 +61,7 @@
 
 // Determine whether this device can process payments using the specified networks and capabilities bitmask
 // See -canMakePaymentsUsingNetworks:
-+ (BOOL)canMakePaymentsUsingNetworks:(NSArray<PKPaymentNetwork> *)supportedNetworks capabilities:(PKMerchantCapability)capabilties API_AVAILABLE(macos(10.16), ios(9.0));
++ (BOOL)canMakePaymentsUsingNetworks:(NSArray<PKPaymentNetwork> *)supportedNetworks capabilities:(PKMerchantCapability)capabilties API_AVAILABLE(macos(11.0), ios(9.0));
 
 // The view controller's delegate.
 @property (nonatomic, weak, nullable) id<PKPaymentAuthorizationViewControllerDelegate> delegate;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationViewControllerDelegate.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationViewControllerDelegate.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationViewControllerDelegate.h	2020-07-01 15:13:23.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationViewControllerDelegate.h	2020-07-17 15:48:45.000000000 -0400
@@ -55,15 +55,15 @@
 // by submitting the payment credential to a processing gateway for payment authorization.
 - (void)paymentAuthorizationViewController:(PKPaymentAuthorizationViewController *)controller
                        didAuthorizePayment:(PKPayment *)payment
-                                   handler:(void (^)(PKPaymentAuthorizationResult *result))completion API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+                                   handler:(void (^)(PKPaymentAuthorizationResult *result))completion API_AVAILABLE(macos(11.0), ios(11.0), watchos(4.0));
 
 // Sent to the delegate before the payment is authorized, but after the user has authenticated using
 // passcode or Touch ID. Optional.
-- (void)paymentAuthorizationViewControllerWillAuthorizePayment:(PKPaymentAuthorizationViewController *)controller API_AVAILABLE(macos(10.16), ios(8.3), watchos(3.0));
+- (void)paymentAuthorizationViewControllerWillAuthorizePayment:(PKPaymentAuthorizationViewController *)controller API_AVAILABLE(macos(11.0), ios(8.3), watchos(3.0));
 
 
 - (void)paymentAuthorizationViewController:(PKPaymentAuthorizationViewController *)controller
-           didRequestMerchantSessionUpdate:(void (^)(PKPaymentRequestMerchantSessionUpdate *update))handler API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0));
+           didRequestMerchantSessionUpdate:(void (^)(PKPaymentRequestMerchantSessionUpdate *update))handler API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0));
 
 // Sent when the user has selected a new shipping method.  The delegate should determine
 // shipping costs based on the shipping method and either the shipping address supplied in the original
@@ -76,7 +76,7 @@
 // until it has invoked the completion block.
 - (void)paymentAuthorizationViewController:(PKPaymentAuthorizationViewController *)controller
                    didSelectShippingMethod:(PKShippingMethod *)shippingMethod
-                                   handler:(void (^)(PKPaymentRequestShippingMethodUpdate *update))completion API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+                                   handler:(void (^)(PKPaymentRequestShippingMethodUpdate *update))completion API_AVAILABLE(macos(11.0), ios(11.0), watchos(4.0));
 
 // Sent when the user has selected a new shipping address.  The delegate should inspect the
 // address and must invoke the completion block with an updated array of PKPaymentSummaryItem objects.
@@ -86,7 +86,7 @@
 
 - (void)paymentAuthorizationViewController:(PKPaymentAuthorizationViewController *)controller
                   didSelectShippingContact:(PKContact *)contact
-                                   handler:(void (^)(PKPaymentRequestShippingContactUpdate *update))completion API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+                                   handler:(void (^)(PKPaymentRequestShippingContactUpdate *update))completion API_AVAILABLE(macos(11.0), ios(11.0), watchos(4.0));
 
 // Sent when the user has selected a new payment card.  Use this delegate callback if you need to
 // update the summary items in response to the card type changing (for example, applying credit card surcharges)
@@ -96,7 +96,7 @@
 
 - (void)paymentAuthorizationViewController:(PKPaymentAuthorizationViewController *)controller
                     didSelectPaymentMethod:(PKPaymentMethod *)paymentMethod
-                                   handler:(void (^)(PKPaymentRequestPaymentMethodUpdate *update))completion API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+                                   handler:(void (^)(PKPaymentRequestPaymentMethodUpdate *update))completion API_AVAILABLE(macos(11.0), ios(11.0), watchos(4.0));
 
 // Deprecated delegate methods
 // These methods are deprecated. Please migrate away from them to their replacements.
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentButton.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentButton.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentButton.h	2020-06-18 00:29:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentButton.h	2020-07-17 06:22:42.000000000 -0400
@@ -18,7 +18,7 @@
 // PKPaymentButton vends a number of Apple Pay related buttons for use inside of your app
 // These buttons can be used to prompt the user to pay with Apple Pay, or set up cards for payment
 // Refer to the Apple Pay developer documentation for more information on how to use this class
-API_AVAILABLE(macos(10.16), ios(8.3))
+API_AVAILABLE(macos(11.0), ios(8.3))
 
 #if TARGET_OS_IPHONE
 @interface PKPaymentButton : UIButton
@@ -28,9 +28,9 @@
 
 + (instancetype)buttonWithType:(PKPaymentButtonType)buttonType style:(PKPaymentButtonStyle)buttonStyle;
 
-- (instancetype)initWithPaymentButtonType:(PKPaymentButtonType)type paymentButtonStyle:(PKPaymentButtonStyle)style API_AVAILABLE(macos(10.16), ios(9.0)) NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithPaymentButtonType:(PKPaymentButtonType)type paymentButtonStyle:(PKPaymentButtonStyle)style API_AVAILABLE(macos(11.0), ios(9.0)) NS_DESIGNATED_INITIALIZER;
 
-@property (nonatomic, assign) CGFloat cornerRadius API_AVAILABLE(macos(10.16), ios(12.0));
+@property (nonatomic, assign) CGFloat cornerRadius API_AVAILABLE(macos(11.0), ios(12.0));
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentMerchantSession.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentMerchantSession.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentMerchantSession.h	2020-06-18 00:29:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentMerchantSession.h	2020-07-17 06:22:42.000000000 -0400
@@ -11,7 +11,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0))
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0))
 @interface PKPaymentMerchantSession : NSObject
 
 - (instancetype)initWithDictionary:(NSDictionary *)dictionary;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentMethod.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentMethod.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentMethod.h	2020-06-18 00:29:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentMethod.h	2020-07-17 06:22:41.000000000 -0400
@@ -15,7 +15,7 @@
 @class PKSecureElementPass;
 
 NS_ASSUME_NONNULL_BEGIN
-API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0))
+API_AVAILABLE(macos(11.0), ios(9.0), watchos(3.0))
 @interface PKPaymentMethod : NSObject
 
 typedef NS_ENUM(NSUInteger, PKPaymentMethodType) {
@@ -24,7 +24,7 @@
     PKPaymentMethodTypeCredit   = 2,
     PKPaymentMethodTypePrepaid  = 3,
     PKPaymentMethodTypeStore    = 4
-} API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
+} API_AVAILABLE(macos(11.0), ios(9.0), watchos(3.0));
 
 // A string describing the instrument that's suitable for display
 // This property will be nil prior to the user authorizing the payment
@@ -38,11 +38,11 @@
 @property (nonatomic, readonly) PKPaymentMethodType type;
 
 // The payment pass - will only be provided if your app is entitled to view the pass in question
-@property (nonatomic, copy, readonly, nullable) PKPaymentPass *paymentPass API_DEPRECATED("Use -[PKPass secureElementPass] instead", macos(10.16, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), watchos(3.0, API_TO_BE_DEPRECATED));
-@property (nonatomic, copy, readonly, nullable) PKSecureElementPass *secureElementPass API_AVAILABLE(ios(13.4), macos(10.16), watchos(6.2));
+@property (nonatomic, copy, readonly, nullable) PKPaymentPass *paymentPass API_DEPRECATED("Use -[PKPass secureElementPass] instead", macos(11.0, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), watchos(3.0, API_TO_BE_DEPRECATED));
+@property (nonatomic, copy, readonly, nullable) PKSecureElementPass *secureElementPass API_AVAILABLE(ios(13.4), macos(11.0), watchos(6.2));
 
 // A partially redacted billing address. Only available if no shipping address info was requested.
-@property (nonatomic, copy, readonly, nullable) CNContact *billingAddress API_AVAILABLE(ios(13.0), macos(10.16), watchos(6.0));
+@property (nonatomic, copy, readonly, nullable) CNContact *billingAddress API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0));
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentPass.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentPass.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentPass.h	2020-06-18 00:29:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentPass.h	2020-07-17 06:22:41.000000000 -0400
@@ -18,12 +18,12 @@
     PKPaymentPassActivationStateActivating,
     PKPaymentPassActivationStateSuspended,
     PKPaymentPassActivationStateDeactivated
-} API_DEPRECATED("Use PKSecureElementPassActivationState instead", macos(10.16, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), watchos(3.0, API_TO_BE_DEPRECATED));
+} API_DEPRECATED("Use PKSecureElementPassActivationState instead", macos(11.0, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), watchos(3.0, API_TO_BE_DEPRECATED));
 
-API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0))
+API_AVAILABLE(macos(11.0), ios(8.0), watchos(3.0))
 @interface PKPaymentPass : PKSecureElementPass
 
-@property (nonatomic, readonly) PKPaymentPassActivationState activationState API_DEPRECATED("Use [PKSecureElementPass passActivationState] instead", macos(10.16, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), watchos(3.0, API_TO_BE_DEPRECATED));
+@property (nonatomic, readonly) PKPaymentPassActivationState activationState API_DEPRECATED("Use [PKSecureElementPass passActivationState] instead", macos(11.0, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), watchos(3.0, API_TO_BE_DEPRECATED));
 
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentRequest.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentRequest.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentRequest.h	2020-06-18 00:36:20.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentRequest.h	2020-07-17 15:48:45.000000000 -0400
@@ -23,16 +23,16 @@
 typedef NS_OPTIONS(NSUInteger, PKMerchantCapability) {
     PKMerchantCapability3DS                                  = 1UL << 0,   // Merchant supports 3DS
     PKMerchantCapabilityEMV                                  = 1UL << 1,   // Merchant supports EMV
-    PKMerchantCapabilityCredit NS_ENUM_AVAILABLE(10_16, 9_0) = 1UL << 2,   // Merchant supports credit
-    PKMerchantCapabilityDebit  NS_ENUM_AVAILABLE(10_16, 9_0) = 1UL << 3    // Merchant supports debit
-} API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0));
+    PKMerchantCapabilityCredit NS_ENUM_AVAILABLE(11_0, 9_0) = 1UL << 2,   // Merchant supports credit
+    PKMerchantCapabilityDebit  NS_ENUM_AVAILABLE(11_0, 9_0) = 1UL << 3    // Merchant supports debit
+} API_AVAILABLE(macos(11.0), ios(8.0), watchos(3.0));
 
 typedef NS_OPTIONS(NSUInteger, PKAddressField) {
     PKAddressFieldNone                               = 0UL,      // No address fields required.
     PKAddressFieldPostalAddress                      = 1UL << 0, // Full street address including name, street, city, state/province, postal code, country.
     PKAddressFieldPhone                              = 1UL << 1,
     PKAddressFieldEmail                              = 1UL << 2,
-    PKAddressFieldName NS_ENUM_AVAILABLE(10_16, 8_3) = 1UL << 3,
+    PKAddressFieldName NS_ENUM_AVAILABLE(11_0, 8_3) = 1UL << 3,
     PKAddressFieldAll                                = (PKAddressFieldPostalAddress|PKAddressFieldPhone|PKAddressFieldEmail|PKAddressFieldName)
 } API_DEPRECATED("Use PKContactField and -requiredShippingContactFields / -requiredBillingContactFields", ios(8.0, 11.0), watchos(3.0, 4.0));
 
@@ -41,19 +41,19 @@
     PKShippingTypeDelivery,
     PKShippingTypeStorePickup,
     PKShippingTypeServicePickup
-}  API_AVAILABLE(macos(10.16), ios(8.3), watchos(3.0));
+}  API_AVAILABLE(macos(11.0), ios(8.3), watchos(3.0));
 
 typedef NS_ENUM(NSUInteger, PKPaymentSummaryItemType) {
     PKPaymentSummaryItemTypeFinal,      // The payment summary item's amount is known to be correct
     PKPaymentSummaryItemTypePending     // The payment summary item's amount is estimated or unknown - e.g, a taxi fare
-}  API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
+}  API_AVAILABLE(macos(11.0), ios(9.0), watchos(3.0));
 
 // PKPaymentSummaryItem Defines a line-item for a payment such as tax, shipping, or discount.
-API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0))
+API_AVAILABLE(macos(11.0), ios(8.0), watchos(3.0))
 @interface PKPaymentSummaryItem : NSObject
 
 + (instancetype)summaryItemWithLabel:(NSString *)label amount:(NSDecimalNumber *)amount;
-+ (instancetype)summaryItemWithLabel:(NSString *)label amount:(NSDecimalNumber *)amount type:(PKPaymentSummaryItemType)type API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
++ (instancetype)summaryItemWithLabel:(NSString *)label amount:(NSDecimalNumber *)amount type:(PKPaymentSummaryItemType)type API_AVAILABLE(macos(11.0), ios(9.0), watchos(3.0));
 
 // A short localized description of the item, e.g. "Tax" or "Gift Card".
 @property (nonatomic, copy) NSString *label;
@@ -64,12 +64,12 @@
 
 // Defaults to PKPaymentSummaryItemTypeFinal
 // Set to PKPaymentSummaryItemTypePending if the amount of the item is not known at this time
-@property (nonatomic, assign) PKPaymentSummaryItemType type API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
+@property (nonatomic, assign) PKPaymentSummaryItemType type API_AVAILABLE(macos(11.0), ios(9.0), watchos(3.0));
 
 @end
 
 // Defines a shipping method for delivering physical goods.
-API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0))
+API_AVAILABLE(macos(11.0), ios(8.0), watchos(3.0))
 @interface PKShippingMethod : PKPaymentSummaryItem
 
 // Application-defined unique identifier for this shipping method.  The application will receive this
@@ -85,28 +85,28 @@
 // PKPaymentRequest defines an application's request to produce a payment instrument for the
 // purchase of goods and services. It encapsulates information about the selling party's payment
 // processing capabilities, an amount to pay, and the currency code.
-API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0))
+API_AVAILABLE(macos(11.0), ios(8.0), watchos(3.0))
 @interface PKPaymentRequest : NSObject
 
 // The payment networks and platforms supported for in-app payment
-+ (NSArray<PKPaymentNetwork> *)availableNetworks API_AVAILABLE(macos(10.16), ios(10.0), watchos(3.0));
++ (NSArray<PKPaymentNetwork> *)availableNetworks API_AVAILABLE(macos(11.0), ios(10.0), watchos(3.0));
 
 // Convenience method to create a payment contact error with the supplied field
 // You may optionally provide a localized description to be displayed to the user.
 // Available display space for descriptions may be limited, so you should keep your messages concise
 + (NSError *)paymentContactInvalidErrorWithContactField:(PKContactField)field
-                                   localizedDescription:(nullable NSString *)localizedDescription API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+                                   localizedDescription:(nullable NSString *)localizedDescription API_AVAILABLE(macos(11.0), ios(11.0), watchos(4.0));
 
 // Convenience method to create a payment shipping address error with the supplied CNPostalAddressKey and description
 + (NSError *)paymentShippingAddressInvalidErrorWithKey:(NSString *)postalAddressKey
-                                  localizedDescription:(nullable NSString *)localizedDescription API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+                                  localizedDescription:(nullable NSString *)localizedDescription API_AVAILABLE(macos(11.0), ios(11.0), watchos(4.0));
 
 // Convenience method to create a payment billing address error with the supplied CNPostalAddressKey and description
 + (NSError *)paymentBillingAddressInvalidErrorWithKey:(NSString *)postalAddressKey
-                                 localizedDescription:(nullable NSString *)localizedDescription API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+                                 localizedDescription:(nullable NSString *)localizedDescription API_AVAILABLE(macos(11.0), ios(11.0), watchos(4.0));
 
 // Convenience method to create a payment shipping address service error with the supplied description
-+ (NSError *)paymentShippingAddressUnserviceableErrorWithLocalizedDescription:(nullable NSString *)localizedDescription API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
++ (NSError *)paymentShippingAddressUnserviceableErrorWithLocalizedDescription:(nullable NSString *)localizedDescription API_AVAILABLE(macos(11.0), ios(11.0), watchos(4.0));
 
 // Identifies the merchant, as previously agreed with Apple.  Must match one of the merchant
 // identifiers in the application's entitlement.
@@ -131,32 +131,32 @@
 
 // Indicates which billing contact fields the merchant requires in order to process a transaction.
 // Currently only postal address may be requested for billing contact. For all other fields use -requiredShippingContactFields
-@property (nonatomic, strong) NSSet<PKContactField> *requiredBillingContactFields API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+@property (nonatomic, strong) NSSet<PKContactField> *requiredBillingContactFields API_AVAILABLE(macos(11.0), ios(11.0), watchos(4.0));
 
 // Indicates which billing address fields are required. The default is PKAddressFieldNone.
 // This property is deprecated and should not be used.
 @property (nonatomic, assign) PKAddressField requiredBillingAddressFields API_DEPRECATED_WITH_REPLACEMENT("requiredBillingContactFields", ios(8.0, 11.0), watchos(2.0, 4.0));
 
 // If the merchant already has a billing address on file, set it here.
-@property (nonatomic, strong, nullable) PKContact *billingContact API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
+@property (nonatomic, strong, nullable) PKContact *billingContact API_AVAILABLE(macos(11.0), ios(9.0), watchos(3.0));
 
 // Indicates which shipping contact fields the merchant requires in order to process a transactions
 //
-@property (nonatomic, strong) NSSet<PKContactField> *requiredShippingContactFields API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0));
+@property (nonatomic, strong) NSSet<PKContactField> *requiredShippingContactFields API_AVAILABLE(macos(11.0), ios(11.0), watchos(4.0));
 
 // Indicates which shipping address fields are required. The default is PKAddressFieldNone.
 // This property is deprecated and should not be used
 @property (nonatomic, assign) PKAddressField requiredShippingAddressFields API_DEPRECATED_WITH_REPLACEMENT("requiredShippingContactFields", ios(8.0, 11.0), watchos(2.0, 4.0));
 
 // If the merchant already has a shipping address on file, set it here.
-@property (nonatomic, strong, nullable) PKContact *shippingContact API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
+@property (nonatomic, strong, nullable) PKContact *shippingContact API_AVAILABLE(macos(11.0), ios(9.0), watchos(3.0));
 
 // Shipping methods supported by the merchant.
 @property (nonatomic, copy, nullable) NSArray<PKShippingMethod *> *shippingMethods;
 
 // Indicates the display mode for the shipping (e.g, "Pick Up", "Ship To", "Deliver To"). Localized.
 // The default is PKShippingTypeShipping
-@property (nonatomic, assign) PKShippingType shippingType API_AVAILABLE(macos(10.16), ios(8.3), watchos(3.0));
+@property (nonatomic, assign) PKShippingType shippingType API_AVAILABLE(macos(11.0), ios(8.3), watchos(3.0));
 
 // Optional merchant-supplied information about the payment request.  Examples of this are an order
 // or cart identifier.  It will be signed and included in the resulting PKPaymentToken.
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentRequestStatus.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentRequestStatus.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentRequestStatus.h	2020-06-18 00:29:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentRequestStatus.h	2020-07-17 06:22:41.000000000 -0400
@@ -13,7 +13,7 @@
 @class PKPaymentSummaryItem;
 @class PKPaymentMerchantSession;
 
-API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0))
+API_AVAILABLE(macos(11.0), ios(11.0), watchos(4.0))
 @interface PKPaymentAuthorizationResult : NSObject
 
 - (instancetype)initWithStatus:(PKPaymentAuthorizationStatus)status
@@ -29,7 +29,7 @@
 
 @end
 
-API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0))
+API_AVAILABLE(macos(11.0), ios(11.0), watchos(4.0))
 @interface PKPaymentRequestUpdate : NSObject
 
 - (instancetype)initWithPaymentSummaryItems:(NSArray<PKPaymentSummaryItem *> *)paymentSummaryItems NS_DESIGNATED_INITIALIZER;
@@ -44,7 +44,7 @@
 
 @end
 
-API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0))
+API_AVAILABLE(macos(11.0), ios(11.0), watchos(4.0))
 @interface PKPaymentRequestShippingContactUpdate : PKPaymentRequestUpdate
 
 // You may optionally supply errors here. 
@@ -58,12 +58,12 @@
 
 @end
 
-API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0))
+API_AVAILABLE(macos(11.0), ios(11.0), watchos(4.0))
 @interface PKPaymentRequestShippingMethodUpdate : PKPaymentRequestUpdate
 
 @end
 
-API_AVAILABLE(macos(10.16), ios(11.0), watchos(4.0))
+API_AVAILABLE(macos(11.0), ios(11.0), watchos(4.0))
 @interface PKPaymentRequestPaymentMethodUpdate : PKPaymentRequestUpdate
 
 // You may optionally supply errors here.
@@ -74,7 +74,7 @@
 @property (null_resettable, nonatomic, copy) NSArray<NSError *> *errors;
 @end
 
-API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0))
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0))
 @interface PKPaymentRequestMerchantSessionUpdate : NSObject
 
 - (instancetype)initWithStatus:(PKPaymentAuthorizationStatus)status
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentToken.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentToken.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentToken.h	2020-06-18 00:29:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentToken.h	2020-07-17 06:22:41.000000000 -0400
@@ -11,11 +11,11 @@
 NS_ASSUME_NONNULL_BEGIN
 
 // Contains the user's payment credentials, encrypted to the merchant.
-API_AVAILABLE(macos(10.16), ios(8.0), watchos(3.0))
+API_AVAILABLE(macos(11.0), ios(8.0), watchos(3.0))
 @interface PKPaymentToken : NSObject
 
 // Describes the properties of the underlying payment instrument selected to fund the payment
-@property (nonatomic, strong, readonly) PKPaymentMethod *paymentMethod API_AVAILABLE(macos(10.16), ios(9.0), watchos(3.0));
+@property (nonatomic, strong, readonly) PKPaymentMethod *paymentMethod API_AVAILABLE(macos(11.0), ios(9.0), watchos(3.0));
 
 // A string that describes the payment instrument the user has selected to fund the payment.
 // Suitable for display, e.g. "Amex 1234".
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKSecureElementPass.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKSecureElementPass.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKSecureElementPass.h	2020-06-18 00:29:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKSecureElementPass.h	2020-07-17 06:22:41.000000000 -0400
@@ -18,9 +18,9 @@
     PKSecureElementPassActivationStateActivating,
     PKSecureElementPassActivationStateSuspended,
     PKSecureElementPassActivationStateDeactivated,
-} NS_SWIFT_NAME(PKSecureElementPass.PassActivationState) API_AVAILABLE(macos(10.16), ios(13.4), watchos(6.2));
+} NS_SWIFT_NAME(PKSecureElementPass.PassActivationState) API_AVAILABLE(macos(11.0), ios(13.4), watchos(6.2));
 
-API_AVAILABLE(macos(10.16), ios(13.4), watchos(6.2))
+API_AVAILABLE(macos(11.0), ios(13.4), watchos(6.2))
 @interface PKSecureElementPass : PKPass
 
 @property (nonatomic, copy, readonly) NSString *primaryAccountIdentifier;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.h	2020-06-18 00:29:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.h	2020-07-17 02:24:44.000000000 -0400
@@ -86,8 +86,8 @@
 #if __has_include(<PassKit/PKPaymentMerchantSession.h>)
 #import <PassKit/PKPaymentMerchantSession.h>
 #endif
-#if __has_include(<PassKit/PKAddTicketConfiguration.h>)
-#import <PassKit/PKAddTicketConfiguration.h>
+#if __has_include(<PassKit/PKAddShareablePassConfiguration.h>)
+#import <PassKit/PKAddShareablePassConfiguration.h>
 #endif
 #if __has_include(<PassKit/PKIssuerProvisioningExtensionAuthorizationProviding.h>)
 #import <PassKit/PKIssuerProvisioningExtensionAuthorizationProviding.h>

```