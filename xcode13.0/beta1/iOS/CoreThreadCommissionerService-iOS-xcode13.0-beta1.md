#CoreThreadCommissionerService.framework
##mandel

``` diff
diff -ruN /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/CTCSDefines.h /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/CTCSDefines.h
--- /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/CTCSDefines.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/CTCSDefines.h	2021-06-01 21:05:51.000000000 -0400
@@ -0,0 +1,31 @@
+//
+//  CTCSDefines.h
+//  CoreThreadRadio
+//
+//  Created by Venkateswara Rao Manepalli on 11/17/20.
+//  Copyright © 2020 Apple. All rights reserved.
+//
+
+#ifndef CTCSDefines_h
+#define CTCSDefines_h
+
+#import <Foundation/Foundation.h>
+
+typedef NS_ENUM(NSInteger, CTCSErrorCode) {
+    CTCSErrorCodeUnknown = -1,
+    CTCSErrorCodeCredentialsNotFound,
+};
+
+typedef NS_ENUM(NSInteger, CTCSXPCErrorCode) {
+    CTCSXPCErrorCodeUnknown = -1,
+    CTCSXPCErrorCodeConnectionInterrupted,
+    CTCSXPCErrorCodeConnectionInvalidated,
+    CTCSXPCErrorCodeEntitlementCheckFailed,
+    CTCSXPCErrorCodeRequestTimedout,
+};
+
+FOUNDATION_EXPORT NSString *const CTCSErrorDomain;
+FOUNDATION_EXPORT NSString *const CTCSXPCErrorDomain;
+FOUNDATION_EXPORT NSString *const CTCSXpcServiceName;
+
+#endif /* CTCSDefines_h */
diff -ruN /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/CTCSThread.h /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/CTCSThread.h
--- /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/CTCSThread.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/CTCSThread.h	2021-06-01 21:05:51.000000000 -0400
@@ -0,0 +1,35 @@
+//
+//  CTCSThread.h
+//  CoreThreadRadio
+//
+//  Created by Venkateswara Rao Manepalli on 11/1/20.
+//  Copyright © 2020 Apple. All rights reserved.
+//
+
+#ifndef CTCSThread_h
+#define CTCSThread_h
+
+#import <Foundation/Foundation.h>
+
+#ifndef CORE_THREAD_EXTERN
+#ifdef __cplusplus
+#define CORE_THREAD_EXTERN   extern "C" __attribute__((visibility ("default")))
+#define CORE_THREAD_HIDDEN   extern "C" __attribute__((visibility ("hidden")))
+#else
+#define CORE_THREAD_EXTERN   extern __attribute__((visibility ("default")))
+#define CORE_THREAD_HIDDEN   extern __attribute__((visibility ("hidden")))
+#endif
+#endif
+#import <CoreThreadCommissionerService/THThreadNetworkBorderAgent.h>
+#import <CoreThreadCommissionerService/THThreadNetworkCredentialsDataSet.h>
+
+#import <CoreThreadCommissionerService/THThreadNetwork.h>
+#import <CoreThreadCommissionerService/THThreadNetworkCredentials.h>
+#import <CoreThreadCommissionerService/THThreadNetworkCredentialsStore.h>
+#import <CoreThreadCommissionerService/THThreadNetworkCredentialsStoreRecord.h>
+
+
+#import <CoreThreadCommissionerService/THThreadNetworkCredentialsActiveDataSetRecord.h>
+
+
+#endif /* CTCSThread_h */
diff -ruN /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/CTCSXPCClient.h /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/CTCSXPCClient.h
--- /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/CTCSXPCClient.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/CTCSXPCClient.h	2021-06-01 21:05:51.000000000 -0400
@@ -0,0 +1,47 @@
+//
+//  CTCSXPCClient.h
+//  CoreThreadRadio
+//
+//  Created by Venkat Manepalli on 10/26/20.
+//  Copyright © 2020 Apple. All rights reserved.
+//
+
+#ifndef XPCClient_h
+#define XPCClient_h
+
+#import <Foundation/Foundation.h>
+#import <CoreThreadCommissionerService/CTCSThread.h>
+#import <CoreThreadCommissionerService/CTCSDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+FOUNDATION_EXPORT const NSTimeInterval DEFAULT_XPC_TIMEOUT;
+
+
+@interface CTCSXPCClient : NSObject
+
+- (instancetype)initWithKeychainAccessGroup:(NSString *)KeychainAccessGroup;
+
+// @mos implementations
+
+- (void)ctcsRetrieveAllActiveDataSetRecordsWithCompletion:(THThreadNetworkAllActiveDataSetRecordsCompletion)completion;
+- (void)ctcsDeleteActiveDataSetRecordForThreadBorderAgent:(THThreadNetworkBorderAgent*)borderAgent completion:(THThreadNetworkErrorBlock)completion;
+- (void)ctcsRetrieveActiveDataSetRecordForThreadBorderAgent:(THThreadNetworkBorderAgent *)borderAgent completion:(THThreadNetworkSingleActiveDataSetRecordCompletion)completion;
+- (void)ctcsStoreThreadNetworkCredentialActiveDataSet:(THThreadNetworkBorderAgent *)borderAgent
+                                          network:(THThreadNetwork *)network
+                               credentialsDataSet:(THThreadNetworkCredentialsDataSet *)credentialsDataSet
+                                      waitForSync:(bool)waitForSync
+                                       completion:(THThreadNetworkStoreResultBlock)completion;
+- (void)ctcsDeleteActiveDataSetRecordWithUniqueIdentifier:(NSUUID*)threadNetworkUniqueIdentifier completion:(THThreadNetworkErrorBlock)completion;
+- (void)ctcsRetrieveActiveDataSetRecordWithUniqueIdentifier:(nonnull NSUUID*)threadNetworkUniqueIdentifier completion:(nonnull THThreadNetworkSingleActiveDataSetRecordCompletion)completion;
+- (void)ctcsRetrievePreferredNetworkWithCompletion:(nonnull THThreadNetworkSingleActiveDataSetRecordCompletion)completion;
+- (void)ctcsDeletePreferredNetworkWithCompletion:(THThreadNetworkErrorBlock)completion;
+- (void)ctcsRetrievePreferredNetworkPassPhraseWithCompletion:(nonnull THThreadNetworkPassPhraseCompletion)completion;
+
+- (void)ctcsRetrieveActiveDataSetRecordForXPANID:(NSData *)extendedPANID completion:(THThreadNetworkSingleActiveDataSetRecordCompletion)completion;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif /* XPCClient_h */
diff -ruN /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/CTCSXPCInterface.h /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/CTCSXPCInterface.h
--- /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/CTCSXPCInterface.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/CTCSXPCInterface.h	2021-06-01 21:05:51.000000000 -0400
@@ -0,0 +1,25 @@
+//
+//  XPCInterface.h
+//  CoreThreadRadio
+//
+//  Created by Venkateswara Rao Manepalli on 11/3/20.
+//  Copyright © 2020 Apple. All rights reserved.
+//
+
+#ifndef XPCInterface_h
+#define XPCInterface_h
+#import <Foundation/Foundation.h>
+#if APPLE_FEATURE_CHIP
+#if APPLE_FEATURE_THREAD_COMMISSIONING_SERVICE
+NS_ASSUME_NONNULL_BEGIN
+
+@interface XPCInterface : NSObject
+
++ (NSXPCInterface*) CTCSCreateXPCTransportInterface;
+
+@end
+
+NS_ASSUME_NONNULL_END
+#endif // APPLE_FEATURE_THREAD_COMMISSIONING_SERVICE
+#endif // CHIP
+#endif /* XPCInterface_h */
diff -ruN /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THNetworkSignature.h /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THNetworkSignature.h
--- /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THNetworkSignature.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THNetworkSignature.h	2021-06-01 21:05:51.000000000 -0400
@@ -0,0 +1,28 @@
+//
+//  THNetworkSignature.h
+//  CoreThreadRadio
+//
+//  Created by Bharat Kulkarni on 2/2/21.
+//  Copyright © 2021 Apple. All rights reserved.
+//
+
+#ifndef THNetworkSignature_h
+#define THNetworkSignature_h
+NS_ASSUME_NONNULL_BEGIN
+CORE_THREAD_EXTERN
+@interface THNetworkSignature : NSObject<NSSecureCoding>
+
+@property (nonatomic, nullable, readonly) NSData* ipv4NwSignature;
+
+@property (nonatomic, nullable, readonly) NSData* ipv6NwSignature;
+
+- (instancetype) initWithSignatures:(nullable NSData*) ipv4NwSignature ipv6NwSignature:(nullable NSData*)ipv6NwSignature NS_DESIGNATED_INITIALIZER;
+
+- (instancetype) initSignaturesWithArrays:(nonnull uint8_t*) ipv4Bytes ipv4BytesLen:(int)ipv4BytesLen ipv6Bytes:(nonnull uint8_t*) ipv6Bytes ipv6BytesLen:(int)ipv6BytesLen;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+NS_ASSUME_NONNULL_END
+#endif /* THNetworkSignature_h */
diff -ruN /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THPreferredThreadNetwork.h /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THPreferredThreadNetwork.h
--- /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THPreferredThreadNetwork.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THPreferredThreadNetwork.h	2021-06-01 21:05:51.000000000 -0400
@@ -0,0 +1,31 @@
+//
+//  THPreferredThreadNetwork.h
+//  CoreThreadRadio
+//
+//  Created by Bharat Kulkarni on 12/14/20.
+//  Copyright © 2020 Apple. All rights reserved.
+//
+
+#ifndef THPreferredThreadNetwork_h
+#define THPreferredThreadNetwork_h
+NS_ASSUME_NONNULL_BEGIN
+CORE_THREAD_EXTERN
+@interface THPreferredThreadNetwork : NSObject<NSSecureCoding>
+@property (nonatomic, readonly) THThreadNetwork *network;
+@property (nonatomic, readonly) THNetworkSignature *networkSignature;
+
+// Metadata
+@property (nonatomic, nullable, readonly) NSDate *creationDate;
+@property (nonatomic, nullable, readonly) NSDate *lastModificationDate;
+
+- (instancetype)initWithThreadNetwork:(THThreadNetwork*)network
+                     networkSignature:(THNetworkSignature*) networkSignature
+                         creationDate:(nullable NSDate*)creationDate
+                 lastModificationDate:(nullable NSDate*)lastModificationDate;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+NS_ASSUME_NONNULL_END
+#endif /* THPreferredThreadNetwork_h */
diff -ruN /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THThreadNetwork.h /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THThreadNetwork.h
--- /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THThreadNetwork.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THThreadNetwork.h	2021-06-01 21:05:51.000000000 -0400
@@ -0,0 +1,27 @@
+//
+//  THThreadNetwork.h
+//  CoreThreadRadio
+//
+//  Copyright © 2020 Apple. All rights reserved.
+//
+#ifndef THThreadNetwork_h
+#define THThreadNetwork_h
+NS_ASSUME_NONNULL_BEGIN
+
+/// The identity of a Thread Network (independent of the credentials).
+CORE_THREAD_EXTERN
+@interface THThreadNetwork : NSObject<NSSecureCoding>
+
+@property (nonatomic, nullable, readonly) NSString *networkName;
+@property (nonatomic, nullable, readonly) NSData *extendedPANID;
+
+- (instancetype)initWithName:(nullable NSString*)networkName
+               extendedPANID:(nullable NSData*)extendedPANID NS_DESIGNATED_INITIALIZER;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
+#endif
diff -ruN /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THThreadNetworkBorderAgent.h /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THThreadNetworkBorderAgent.h
--- /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THThreadNetworkBorderAgent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THThreadNetworkBorderAgent.h	2021-06-01 21:05:52.000000000 -0400
@@ -0,0 +1,27 @@
+//
+//  THThreadNetworkBorderAgent.h
+//  CoreThreadRadio
+//
+//  Created by Bharat Kulkarni on 10/3/20.
+//  Copyright © 2020 Apple. All rights reserved.
+//
+#ifndef THThreadNetworkBorderAgent_h
+#define THThreadNetworkBorderAgent_h
+NS_ASSUME_NONNULL_BEGIN
+
+/// The identity of a Thread Network Border Agent (independent of the credentials).
+
+CORE_THREAD_EXTERN
+@interface THThreadNetworkBorderAgent : NSObject<NSSecureCoding>
+
+// @mOS : place holder for Border Agent discriminator
+@property (nonatomic, nullable, readonly) NSData *discriminatorId;
+
+- (instancetype)initWithBaDiscrId:(nullable NSData*)discriminatorId NS_DESIGNATED_INITIALIZER;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+NS_ASSUME_NONNULL_END
+#endif
diff -ruN /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THThreadNetworkCredentials.h /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THThreadNetworkCredentials.h
--- /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THThreadNetworkCredentials.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THThreadNetworkCredentials.h	2021-06-01 21:05:51.000000000 -0400
@@ -0,0 +1,62 @@
+//
+//  THThreadNetworkCredentials.h
+//  CoreThreadRadio
+//
+//  Copyright © 2020 Apple. All rights reserved.
+//
+#ifndef THThreadNetworkCredentials_h
+#define THThreadNetworkCredentials_h
+NS_ASSUME_NONNULL_BEGIN
+
+/// The channel a Thread network is using.
+typedef uint8_t THNetworkChannel_t;
+
+/// A sentinel "no channel" value.
+CORE_THREAD_EXTERN THNetworkChannel_t const kTHNetworkChannel_None;
+
+/// Credentials to join a Thread network.
+///
+/// All fields are optional.
+CORE_THREAD_EXTERN
+@interface THThreadNetworkCredentials : NSObject<NSSecureCoding>
+
+/// Credentials.
+@property (nonatomic, nullable, copy) NSData *masterKey;
+@property (nonatomic, nullable, copy) NSString *passPhrase;
+@property (nonatomic, nullable, copy) NSData *PSKc;
+
+/// Network Attributes.
+@property (nonatomic) THNetworkChannel_t channel;
+@property (nonatomic, nullable, copy) NSData *PANID;
+
+/// Metadata
+/// Private application-specific string; unused by implementation but preserved for application use.
+@property (nonatomic, nullable, copy) NSString *userInfo;
+
+@property (nonatomic, retain) THThreadNetworkCredentialsDataSet *credentialsDataSet;
+@property (nonatomic) BOOL isActiveDevice;
+
+/// Create a new credential entry with nil values for all other properties.
+- (instancetype)init;
+
+/// Create a credential with explicit values.
+- (instancetype) initWithMasterKey:(nullable NSData*)masterKey
+                     passPhrase:(nullable NSString*)passPhrase
+                           PSKc:(nullable NSData*)PSKc
+                        channel:(THNetworkChannel_t)channel
+                          PANID:(nullable NSData*)PANID
+                          userInfo:(nullable NSString*)userInfo;
+
+- (instancetype) initWithMasterKey:(nullable NSData*)masterKey
+                     passPhrase:(nullable NSString*)passPhrase
+                           PSKc:(nullable NSData*)PSKc
+                        channel:(THNetworkChannel_t)channel
+                          PANID:(nullable NSData*)PANID
+                       userInfo:(nullable NSString*)userInfo
+              credentialDataSet:(nullable THThreadNetworkCredentialsDataSet*)credentialDataSet
+                    isActiveDevice:(BOOL)isActiveDevice;
+
+@end
+
+NS_ASSUME_NONNULL_END
+#endif
diff -ruN /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THThreadNetworkCredentialsActiveDataSetRecord.h /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THThreadNetworkCredentialsActiveDataSetRecord.h
--- /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THThreadNetworkCredentialsActiveDataSetRecord.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THThreadNetworkCredentialsActiveDataSetRecord.h	2021-06-01 21:05:51.000000000 -0400
@@ -0,0 +1,40 @@
+//
+//  THThreadNetworkCredentialsActiveDataSetRecord.h
+//  CoreThreadRadio
+//
+//  Created by Bharat Kulkarni on 10/3/20.
+//  Copyright © 2020 Apple. All rights reserved.
+//
+#ifndef THThreadNetworkCredentialsActiveDataSetRecord_h
+#define THThreadNetworkCredentialsActiveDataSetRecord_h
+NS_ASSUME_NONNULL_BEGIN
+
+/// An unique active data set record entry in the Store.
+///
+/// Each entry in the store has a uniqueIdentifier (that can be used for retrieving exactly this record or for deleting this record).
+///
+/// An entry is identified by the THThreadNetwork (the public information about the network) and its credential.
+/// There is other metadata maintained by the store about the record.
+
+CORE_THREAD_EXTERN
+@interface THThreadNetworkCredentialsActiveDataSetRecord : NSObject<NSSecureCoding>
+
+// Details.
+@property (nonatomic, readonly) THThreadNetworkBorderAgent *borderAgent;
+@property (nonatomic, readonly) THThreadNetworkCredentialsDataSet *credentialsDataSet;
+
+@property (nonatomic, readonly) THThreadNetwork *network;
+@property (nonatomic) THThreadNetworkCredentials *credentials;
+
+// Metadata.
+@property (nonatomic, readonly) NSUUID *uniqueIdentifier;
+@property (nonatomic, readonly) NSString *keychainAccessGroup;
+@property (nonatomic, nullable, readonly) NSDate *creationDate;
+@property (nonatomic, nullable, readonly) NSDate *lastModificationDate;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+NS_ASSUME_NONNULL_END
+#endif
diff -ruN /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THThreadNetworkCredentialsDataSet.h /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THThreadNetworkCredentialsDataSet.h
--- /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THThreadNetworkCredentialsDataSet.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THThreadNetworkCredentialsDataSet.h	2021-06-01 21:05:51.000000000 -0400
@@ -0,0 +1,34 @@
+//
+//  THThreadNetworkCredentialsDataSet.h
+//  CoreThreadRadio
+//
+//  Created by Bharat Kulkarni on 10/3/20.
+//  Copyright © 2020 Apple. All rights reserved.
+//
+#ifndef THThreadNetworkCredentialsDataSet_h
+#define THThreadNetworkCredentialsDataSet_h
+NS_ASSUME_NONNULL_BEGIN
+
+/// Data Set  to join a Thread network.
+///
+/// All fields are optional.
+CORE_THREAD_EXTERN
+@interface THThreadNetworkCredentialsDataSet : NSObject<NSSecureCoding>
+
+/// Credentials.
+@property (nonatomic, nullable, copy) NSData *dataSetArray;
+
+/// Metadata
+/// Private application-specific string; unused by implementation but preserved for application use.
+@property (nonatomic, nullable, copy) NSString *userInfo;
+
+/// Create a new credential entry with nil values for all other properties.
+- (instancetype)init;
+
+/// Create a credential with explicit values.
+- (instancetype)initWithDataSetArray:(nullable NSData*)dataSetArray
+                            userInfo:(nullable NSString*)userInfo;
+
+@end
+NS_ASSUME_NONNULL_END
+#endif
diff -ruN /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THThreadNetworkCredentialsStore.h /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THThreadNetworkCredentialsStore.h
--- /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THThreadNetworkCredentialsStore.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THThreadNetworkCredentialsStore.h	2021-06-01 21:05:51.000000000 -0400
@@ -0,0 +1,147 @@
+//
+//  THThreadNetworkCredentialsStore.h
+//  CoreThreadRadio
+//
+//  Copyright © 2020 Apple. All rights reserved.
+//
+#ifndef THThreadNetworkCredentialsStore_h
+#define THThreadNetworkCredentialsStore_h
+@class THThreadNetwork;
+@class THThreadNetworkCredentials;
+@class THThreadNetworkCredentialsStoreRecord;
+@class THThreadNetworkBorderAgent;
+@class THThreadNetworkCredentialsDataSet;
+@class THThreadNetworkCredentialsActiveDataSetRecord;
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef void (^THThreadNetworkCredentialsCompletion)(NSSet<THThreadNetworkCredentialsStoreRecord*>* _Nullable credentialsStoreRecords, NSError* _Nullable error);
+typedef void (^THThreadNetworkSingleCredentialsCompletion)(THThreadNetworkCredentialsStoreRecord* _Nullable credentialsStoreRecord, NSError* _Nullable error);
+typedef void (^THThreadNetworkStoreResultBlock)(NSUUID* _Nullable recordUniqueIdentifier, NSError* _Nullable error);
+typedef void (^THThreadNetworkErrorBlock)(NSError* _Nullable error);
+
+/// single active data set record
+typedef void(^THThreadNetworkSingleActiveDataSetRecordCompletion)(THThreadNetworkCredentialsActiveDataSetRecord* _Nullable credetialsActiveDataSetRecord, NSError* _Nullable error);
+
+/// set of all active data set records
+typedef void(^THThreadNetworkAllActiveDataSetRecordsCompletion)(NSSet<THThreadNetworkCredentialsActiveDataSetRecord*>* _Nullable credetialsActiveDataSetRecords, NSError* _Nullable error);
+
+/// Return Passphrase (PSKC)
+typedef void(^THThreadNetworkPassPhraseCompletion)(NSData* _Nullable passPhrase, NSError* _Nullable error);
+
+/// A database of all network credentials for all known Thread Networks.
+///
+/// The database is a collection of credentials that map the public informtaion about the network (`THThreadNetwork`) to a set of credentials that have been stored
+/// that are related to that record. In the general case, there may be multiple Thread networks with the same public information.
+///
+/// Each record in the database has a creator (the bundle identifier that contributed the record to the database). Only the creator may update or delete the credential or its properties.
+/// All applications can see all credentials stored for a given `THThreadNetwork` (although some fields will be redacted for records that were not created by that application).
+/// Therefore, if an application adds a new router to an existing network, it should contribute a new `THThreadNetworkCredentials` to the store (in case the original creator
+/// is deleted or removes its entries).
+///
+/// All operations are asynchronous and completion blocks will be invoked from an arbitrary queue.
+CORE_THREAD_EXTERN
+@protocol THThreadNetworkCredentialsStore <NSObject>
+
+/// Look up all known credentials for the given Thread network information.
+///
+/// @param threadNetwork The public information about the network.
+/// @param completion the completion for the operation. On success, the completion is called with a `NSSet` of all known credentials (and nil error).
+///                  On failure, the completion is called with `error` (and a nil `NSSet`).
+- (void)retrieveAllRecordsForNetwork:(THThreadNetwork*)threadNetwork
+                          completion:(THThreadNetworkCredentialsCompletion)completion;
+
+/// Get a credential with the given unique identifier, if it exists.
+///
+/// Get exactly one credential (if it exists) that has the given unique identifier, along with the public information about that credential.
+/// If no credential with that identifier exists, then the completion will return nil for all parameters (including error).
+///
+/// @param uniqueIdentifier The `uniqueIdentifier` of the exact credential to look up.
+/// @param completion the completion for the operation. On success, the completion is called with the `THThreadNetwork` and `THThreadNetworkCredentials` with that identifier.
+///                  On failure, the completion is called with `error` (and a nil network and credentials parameter).
+- (void)retrieveRecordWithUniqueIdentifier:(NSUUID*)uniqueIdentifier
+                                completion:(THThreadNetworkSingleCredentialsCompletion)completion;
+
+/// Look up all known credentials that are owned by this application.
+///
+/// @param completion the completion for the operation. On success, the completion is called with a `NSSet` of all known credential records (and nil error).
+///                  On failure, the completion is called with `error` (and a nil `NSSet`).
+- (void)retrieveAllRecordsWithCompletion:(THThreadNetworkCredentialsCompletion)completion;
+
+/// Store the credentials to the database for the given network.
+///
+/// Add a new entry to the store, or update an existing entry. Entries are unique if the `threadNetwork` and `keychainAccessGroup`
+/// are the same.`
+- (void)storeCredentials:(THThreadNetworkCredentials*)credentials
+              forNetwork:(THThreadNetwork*)threadNetwork
+              completion:(THThreadNetworkStoreResultBlock)completion;
+
+
+/// Store the credentials to the database for the given network
+///
+/// Add a new entry to the store, or update an existing entry. Entries are unique if the `threadNetwork` and `keychainAccessGroup`
+/// are the same.
+/// Based on waitForSync flag, it can wait for credentials to get synced with iCloud
+///         waitForSync = True : wait for sync
+///         waitForSync = False : Do not wait for sync
+- (void)storeCredentials:(THThreadNetworkCredentials*)credentials
+              waitForSync:(bool)waitForSync
+              forNetwork:(THThreadNetwork*)threadNetwork
+              completion:(THThreadNetworkStoreResultBlock)completion;
+
+/// Delete the credentials with the given network, if it exists and was created by this application.
+- (void)deleteRecordForNetwork:(THThreadNetwork*)threadNetwork
+                    completion:(THThreadNetworkErrorBlock)completion;
+
+/// Delete the credentials with the given unique identifier, if it exists and was created by this application.
+- (void)deleteRecordWithUniqueIdentifier:(NSUUID*)uniqueIdentifier
+                              completion:(THThreadNetworkErrorBlock)completion;
+
+
+// @mOS : declarations :
+- (void)deleteActiveDataSetRecordWithUniqueIdentifier:(NSUUID*)threadNetworkUniqueIdentifier completion:(THThreadNetworkErrorBlock)completion;
+
+- (void)deleteActiveDataSetRecordForThreadBorderAgent:(THThreadNetworkBorderAgent*)borderAgent completion:(THThreadNetworkErrorBlock)completion;
+
+- (void)retrieveAllActiveDataSetRecordsForNetwork:(THThreadNetwork*)threadNetwork completion:(THThreadNetworkAllActiveDataSetRecordsCompletion)completion;
+
+- (void)retrieveAllActiveDataSetRecordsWithCompletion:(THThreadNetworkAllActiveDataSetRecordsCompletion)completion;
+
+- (void)retrieveActiveDataSetRecordWithUniqueIdentifier:(nonnull NSUUID*)threadNetworkUniqueIdentifier completion:(nonnull THThreadNetworkSingleActiveDataSetRecordCompletion)completion;
+
+- (void)retrieveActiveDataSetRecordWithExtendedPANId:(nonnull NSData*)xpanId completion:(nonnull THThreadNetworkSingleActiveDataSetRecordCompletion)completion;
+
+- (void)retrieveActiveDataSetRecordForThreadBorderAgent:(THThreadNetworkBorderAgent *)borderAgent completion:(THThreadNetworkSingleActiveDataSetRecordCompletion)completion;
+
+- (void)retrieveAllActiveDataSetRecordsForClientKeychainAccessGroup:(NSString*)clientKeychainAccessGroup
+                                         compleiton:(THThreadNetworkAllActiveDataSetRecordsCompletion)completion;
+
+- (void)storeThreadNetworkCredentialActiveDataSet:(THThreadNetworkBorderAgent *)borderAgent
+                                          network:(THThreadNetwork *)network
+                               credentialsDataSet:(THThreadNetworkCredentialsDataSet *)credentialsDataSet
+                                      waitForSync:(bool)waitForSync
+                                       completion:(THThreadNetworkStoreResultBlock)completion;
+
+// Apple Internal API
+- (void)storeThreadNetworkCredentialActiveDataSet:(THThreadNetworkBorderAgent *)borderAgent
+                                          network:(THThreadNetwork *)network
+                                      credentials:(THThreadNetworkCredentials*)credentials
+                               credentialsDataSet:(THThreadNetworkCredentialsDataSet *)credentialsDataSet
+                                      waitForSync:(bool)waitForSync
+                                       completion:(THThreadNetworkStoreResultBlock)completion;
+
+- (void)retrieveActiveDataSetRecordWithUniqueIdentifierWithKeychainAccessGroup:(NSUUID*)threadNetworkUniqueIdentifier completion:(THThreadNetworkSingleActiveDataSetRecordCompletion)completion;
+- (void)retrieveActiveDataSetRecordForThreadBorderAgentWithKeychainAccessGroup:(THThreadNetworkBorderAgent *)borderAgent completion:(THThreadNetworkSingleActiveDataSetRecordCompletion)completion;
+- (void)deleteActiveDataSetRecordWithUniqueIdentifierWithKeychainAccessGroup:(NSUUID*)threadNetworkUniqueIdentifier completion:(THThreadNetworkErrorBlock)completion;
+- (void)deleteActiveDataSetRecordForThreadBorderAgentWithKeychainAccessGroup:(THThreadNetworkBorderAgent*)borderAgent completion:(THThreadNetworkErrorBlock)completion;
+
+- (void)retrievePreferredNetworkWithCompletion:(THThreadNetworkSingleActiveDataSetRecordCompletion)completion;
+
+- (void)deletePreferredNetworkWithCompletion:(THThreadNetworkErrorBlock)completion;
+
+- (void) validateRecordWithMdnsScanWithDataSet:(NSData *)activeOperationalDataSet completion:(void (^)(BOOL isValid, THThreadNetwork* _Nullable network, NSError *_Nullable error))completion;
+
+@end
+
+NS_ASSUME_NONNULL_END
+#endif
diff -ruN /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THThreadNetworkCredentialsStoreRecord.h /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THThreadNetworkCredentialsStoreRecord.h
--- /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THThreadNetworkCredentialsStoreRecord.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreThreadCommissionerService.framework/Headers/THThreadNetworkCredentialsStoreRecord.h	2021-06-01 21:05:52.000000000 -0400
@@ -0,0 +1,36 @@
+//
+//  THThreadNetworkCredentialsStoreRecord.h
+//  CoreThreadRadio
+//
+//  Copyright © 2020 Apple. All rights reserved.
+//
+#ifndef THThreadNetworkCredentialsStoreRecord_h
+#define THThreadNetworkCredentialsStoreRecord_h
+NS_ASSUME_NONNULL_BEGIN
+
+/// A unique entry in the Store.
+///
+/// Each entry in the store has a uniqueIdentifier (that can be used for retrieving exactly this record or for deleting this record).
+///
+/// An entry is identified by the THThreadNetwork (the public information about the network) and its credential.
+/// There is other metadata maintained by the store about the record.
+CORE_THREAD_EXTERN
+@interface THThreadNetworkCredentialsStoreRecord : NSObject<NSSecureCoding>
+
+// Details.
+@property (nonatomic, readonly) THThreadNetwork *network;
+@property (nonatomic, readonly) THThreadNetworkCredentials *credentials;
+
+// Metadata.
+@property (nonatomic, readonly) NSUUID *uniqueIdentifier;
+@property (nonatomic, readonly) NSString *keychainAccessGroup;
+@property (nonatomic, nullable, readonly) NSDate *creationDate;
+@property (nonatomic, nullable, readonly) NSDate *lastModificationDate;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
+#endif

```
