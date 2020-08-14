# PassKit.framework
https://github.com/xamarin/xamarin-macios/pull/9218

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddShareablePassConfiguration.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddShareablePassConfiguration.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddShareablePassConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddShareablePassConfiguration.h	2020-07-01 15:13:23.000000000 -0400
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
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddTicketConfiguration.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddTicketConfiguration.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddTicketConfiguration.h	2020-06-18 10:42:44.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddTicketConfiguration.h	1969-12-31 19:00:00.000000000 -0500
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
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.h	2020-06-18 10:42:44.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.h	2020-07-01 15:13:23.000000000 -0400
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