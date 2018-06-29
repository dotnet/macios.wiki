#StoreKit.framework
https://github.com/xamarin/xamarin-macios/pull/4367

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKDownload.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKDownload.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKDownload.h	2018-03-01 02:05:28.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKDownload.h	2018-05-15 12:08:03.000000000 -0700
@@ -2,68 +2,69 @@
 //  SKDownload.h
 //  StoreKit
 //
-//  Copyright 2012 Apple, Inc. All rights reserved.
+//  Copyright (c) 2012 Apple Inc. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
 #import <StoreKit/StoreKitDefines.h>
 
-@class SKPaymentTransaction;
-
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NS_ENUM(NSInteger, SKDownloadState)
-{
-	SKDownloadStateWaiting,
-	SKDownloadStateActive,
-	SKDownloadStatePaused,
-	SKDownloadStateFinished,
-	SKDownloadStateFailed,
-	SKDownloadStateCancelled
-} NS_AVAILABLE_MAC(10_8);
+@class SKPaymentTransaction;
 
+typedef NS_ENUM(NSInteger, SKDownloadState) {
+    SKDownloadStateWaiting,     // Download is inactive, waiting to be downloaded
+    SKDownloadStateActive,      // Download is actively downloading
+    SKDownloadStatePaused,      // Download was paused by the user
+    SKDownloadStateFinished,    // Download is finished, content is available
+    SKDownloadStateFailed,      // Download failed
+    SKDownloadStateCancelled,   // Download was cancelled
+} NS_AVAILABLE(10_8, 6_0);
 
-// Model class to define a download for a particular product
-SK_EXTERN_CLASS_AVAILABLE(10_8)
-@interface SKDownload : NSObject
-{
+SK_EXTERN NSTimeInterval SKDownloadTimeRemainingUnknown NS_AVAILABLE(10_14, 6_0);
+
+SK_EXTERN_CLASS_AVAILABLE(10_8, 6_0) @interface SKDownload : NSObject {
 @private
     id _internal;
 }
 
-// Product identifier entered in iTunesConnect
-@property(nonatomic, readonly) NSString *contentIdentifier NS_AVAILABLE_MAC(10_8);
+// State of the download
+@property(nonatomic, readonly) SKDownloadState state NS_AVAILABLE(10_8, 12_0);
+@property(nonatomic, readonly) SKDownloadState downloadState NS_DEPRECATED_IOS(6_0, 12_0, "Use [SKDownload state] instead");
 
-// Download state
-@property(nonatomic, readonly) SKDownloadState state NS_AVAILABLE_MAC(10_8);
+// Total size of the content, in bytes
+#if TARGET_OS_OSX
+@property(nonatomic, copy, readonly) NSNumber *contentLength NS_AVAILABLE_MAC(10_8);
+#else
+@property(nonatomic, readonly) long long contentLength NS_AVAILABLE_IOS(6_0);
+#endif
 
-// Content URL
-@property(nonatomic, readonly, nullable) NSURL *contentURL NS_AVAILABLE_MAC(10_8);
+// Identifier for this content
+@property(nonatomic, readonly) NSString *contentIdentifier NS_AVAILABLE(10_8, 6_0);
 
-// Download progress 
-@property(nonatomic, readonly) float progress NS_AVAILABLE_MAC(10_8);
+// Location of the content data, if state is SKDownloadStateFinished
+@property(nonatomic, readonly, nullable) NSURL *contentURL NS_AVAILABLE(10_8, 6_0);
 
-// Last error, can be NULL
-@property(nonatomic, copy, readonly, nullable) NSError *error NS_AVAILABLE_MAC(10_8);
+// Content version
+@property(nonatomic, readonly) NSString *contentVersion NS_AVAILABLE(10_8, 6_0);
 
-// Estimated number of seconds remaining in the download
-@property(nonatomic, readonly) NSTimeInterval timeRemaining NS_AVAILABLE_MAC(10_8);
+// Failure error, if state is SKDownloadStateFailed
+@property(nonatomic, readonly, nullable) NSError *error NS_AVAILABLE(10_8, 6_0);
 
-// Filesize of the asset
-@property(nonatomic, copy, readonly) NSNumber *contentLength NS_AVAILABLE_MAC(10_8);
+// Overall progress for the download [0..1]
+@property(nonatomic, readonly) float progress NS_AVAILABLE(10_8, 6_0);
 
-// Version string of the product
-@property(nonatomic, copy, readonly) NSString *contentVersion NS_AVAILABLE_MAC(10_8);
+// Estimated time remaining to complete the download, in seconds.  Value is SKDownloadTimeRemainingUnknown if estimate is unknownxx.
+@property(nonatomic, readonly) NSTimeInterval timeRemaining NS_AVAILABLE(10_8, 6_0);
 
-// The transaction associated with the downloadable file
-@property(nonatomic, readonly) SKPaymentTransaction *transaction NS_AVAILABLE_MAC(10_11);
+// Transaction for this download
+@property(nonatomic, readonly) SKPaymentTransaction *transaction NS_AVAILABLE(10_11, 6_0);
 
-//
-+ (nullable NSURL *) contentURLForProductID:(NSString *)productID NS_AVAILABLE_MAC(10_8);
 
-// Deletes the content for that identifier from disk
-+ (void) deleteContentForProductID:(NSString *)productID NS_AVAILABLE_MAC(10_8);
++ (nullable NSURL *)contentURLForProductID:(NSString *)productID NS_AVAILABLE_MAC(10_8);
 
+// Deletes the content for that identifier from disk
++ (void)deleteContentForProductID:(NSString *)productID NS_AVAILABLE_MAC(10_8);
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKError.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKError.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKError.h	2018-03-01 02:05:28.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKError.h	2018-05-15 12:08:03.000000000 -0700
@@ -8,18 +8,21 @@
 #import <Foundation/Foundation.h>
 #import <StoreKit/StoreKitDefines.h>
 
-
 NS_ASSUME_NONNULL_BEGIN
 
-SK_EXTERN NSString * const SKErrorDomain NS_AVAILABLE_MAC(10_7);
+SK_EXTERN NSString * const SKErrorDomain NS_AVAILABLE(10_7, 3_0);
 
 // error codes for the SKErrorDomain
-typedef NS_ENUM(NSInteger, SKErrorCode) {
+typedef NS_ENUM(NSInteger,SKErrorCode) {
     SKErrorUnknown,
-    SKErrorClientInvalid,       // client is not allowed to issue the request, etc.
-    SKErrorPaymentCancelled,    // user cancelled the request, etc.
-    SKErrorPaymentInvalid,      // purchase identifier was invalid, etc.
-    SKErrorPaymentNotAllowed    // this machine is not allowed to make the payment
+    SKErrorClientInvalid,                                                     // client is not allowed to issue the request, etc.
+    SKErrorPaymentCancelled,                                                  // user cancelled the request, etc.
+    SKErrorPaymentInvalid,                                                    // purchase identifier was invalid, etc.
+    SKErrorPaymentNotAllowed,                                                 // this device is not allowed to make the payment
+    SKErrorStoreProductNotAvailable NS_ENUM_AVAILABLE(NA, 3_0),               // Product is not available in the current storefront
+    SKErrorCloudServicePermissionDenied NS_ENUM_AVAILABLE(NA, 9_3),           // user has not allowed access to cloud service information
+    SKErrorCloudServiceNetworkConnectionFailed NS_ENUM_AVAILABLE(NA, 9_3),    // the device could not connect to the nework
+    SKErrorCloudServiceRevoked NS_ENUM_AVAILABLE(NA, 10_3),                   // user has revoked permission to use this cloud service
 };
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKPayment.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKPayment.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKPayment.h	2018-03-01 02:05:28.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKPayment.h	2018-05-15 12:08:03.000000000 -0700
@@ -12,38 +12,40 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-//Model class to define a payment for a particular product
-SK_EXTERN_CLASS_AVAILABLE(10_7)
-@interface SKPayment : NSObject <NSCopying, NSMutableCopying>
-{
-@protected
+SK_EXTERN_CLASS_AVAILABLE(10_7, 3_0) @interface SKPayment : NSObject <NSCopying, NSMutableCopying> {
+@private
     id _internal;
 }
 
-+ (instancetype)paymentWithProduct:(SKProduct *)product NS_AVAILABLE_MAC(10_7);
++ (instancetype)paymentWithProduct:(SKProduct *)product NS_AVAILABLE(10_7, 3_0);
+
++ (id)paymentWithProductIdentifier:(NSString *)identifier NS_DEPRECATED_IOS(3_0, 5_0, "Use +paymentWithProduct: after fetching the available products using SKProductsRequest");
 
 // Identifier agreed upon with the store.  Required.
-@property(nonatomic, copy, readonly) NSString *productIdentifier NS_AVAILABLE_MAC(10_7);
+@property(nonatomic, copy, readonly) NSString *productIdentifier NS_AVAILABLE(10_7, 3_0);
 
 // Payment request data agreed upon with the store.  Optional.
-@property(nonatomic, copy, readonly, nullable) NSData *requestData NS_AVAILABLE_MAC(10_7);
+@property(nonatomic, copy, readonly, nullable) NSData *requestData NS_AVAILABLE(10_7, 3_0);
 
 // default: 1.  Must be at least 1.
-@property(nonatomic, readonly) NSInteger quantity NS_AVAILABLE_MAC(10_7);
+@property(nonatomic, readonly) NSInteger quantity NS_AVAILABLE(10_7, 3_0);
 
 // Application-specific user identifier.  Optional.
-@property(nonatomic, copy, readonly, nullable) NSString *applicationUsername NS_AVAILABLE_MAC(10_9);
+@property(nonatomic, copy, readonly, nullable) NSString *applicationUsername NS_AVAILABLE(10_9, 7_0);
+
+// Force an "ask to buy" flow for this payment, in the sandbox
+@property(nonatomic, readonly) BOOL simulatesAskToBuyInSandbox NS_AVAILABLE(10_14, 8_3);
 
 @end
 
 
-SK_EXTERN_CLASS_AVAILABLE(10_7)
-@interface SKMutablePayment : SKPayment
+SK_EXTERN_CLASS_AVAILABLE(10_7, 3_0) @interface SKMutablePayment : SKPayment
 
-@property(nonatomic, copy) NSString *productIdentifier NS_AVAILABLE_MAC(10_7);
-@property(nonatomic) NSInteger quantity NS_AVAILABLE_MAC(10_7);
-@property(nonatomic, copy, nullable) NSData *requestData NS_AVAILABLE_MAC(10_7);
-@property(nonatomic, copy, nullable) NSString *applicationUsername NS_AVAILABLE_MAC(10_9);
+@property(nonatomic, copy, readwrite, nullable) NSString *applicationUsername NS_AVAILABLE(10_9, 7_0);
+@property(nonatomic, copy, readwrite) NSString *productIdentifier NS_AVAILABLE(10_7, 3_0);
+@property(nonatomic, readwrite) NSInteger quantity NS_AVAILABLE(10_7, 3_0);
+@property(nonatomic, copy, readwrite, nullable) NSData *requestData NS_AVAILABLE(10_7, 3_0);
+@property(nonatomic, readwrite) BOOL simulatesAskToBuyInSandbox NS_AVAILABLE(10_14, 8_3);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKPaymentQueue.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKPaymentQueue.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKPaymentQueue.h	2018-03-01 02:05:28.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKPaymentQueue.h	2018-05-31 01:41:18.000000000 -0700
@@ -11,45 +11,48 @@
 @class SKDownload;
 @class SKPayment;
 @class SKPaymentTransaction;
+@class SKProduct;
 @protocol SKPaymentTransactionObserver;
 
 NS_ASSUME_NONNULL_BEGIN
 
 // SKPaymentQueue interacts with the server-side payment queue
-SK_EXTERN_CLASS_AVAILABLE(10_7)
-@interface SKPaymentQueue : NSObject
-{
+SK_EXTERN_CLASS_AVAILABLE(10_7, 3_0) @interface SKPaymentQueue : NSObject {
 @private
     id _internal;
 }
 
-+ (instancetype) defaultQueue NS_AVAILABLE_MAC(10_7);
++ (instancetype)defaultQueue NS_AVAILABLE(10_7, 3_0);
 
 // NO if this device is not able or allowed to make payments
-+ (BOOL) canMakePayments NS_AVAILABLE_MAC(10_7);
++ (BOOL)canMakePayments NS_AVAILABLE(10_7, 3_0);
 
 // Asynchronous.  Add a payment to the server queue.  The payment is copied to add an SKPaymentTransaction to the transactions array.  The same payment can be added multiple times to create multiple transactions.
-- (void) addPayment:(SKPayment *)payment NS_AVAILABLE_MAC(10_7);
+- (void)addPayment:(SKPayment *)payment NS_AVAILABLE(10_7, 3_0);
 
 // Asynchronous.  Will add completed transactions for the current user back to the queue to be re-completed.  User will be asked to authenticate.  Observers will receive 0 or more -paymentQueue:updatedTransactions:, followed by either -paymentQueueRestoreCompletedTransactionsFinished: on success or -paymentQueue:restoreCompletedTransactionsFailedWithError: on failure.  In the case of partial success, some transactions may still be delivered.
-- (void) restoreCompletedTransactions NS_AVAILABLE_MAC(10_7);
-- (void) restoreCompletedTransactionsWithApplicationUsername:(nullable NSString *)username NS_AVAILABLE_MAC(10_9);
+- (void)restoreCompletedTransactions  NS_AVAILABLE(10_7, 3_0);
+- (void)restoreCompletedTransactionsWithApplicationUsername:(nullable NSString *)username NS_AVAILABLE(10_9, 7_0);
 
 // Asynchronous.  Remove a finished (i.e. failed or completed) transaction from the queue.  Attempting to finish a purchasing transaction will throw an exception.
-- (void) finishTransaction:(SKPaymentTransaction *)transaction NS_AVAILABLE_MAC(10_7);
+- (void)finishTransaction:(SKPaymentTransaction *)transaction NS_AVAILABLE(10_7, 3_0);
+
+// Asynchronous.  Start the given downloads (SKDownload).
+- (void)startDownloads:(NSArray<SKDownload *> *)downloads NS_AVAILABLE(10_8, 6_0);
+
+// Asynchronous.  Pause/resume downloads (SKDownload).
+- (void)pauseDownloads:(NSArray<SKDownload *> *)downloads NS_AVAILABLE(10_8, 6_0);
+- (void)resumeDownloads:(NSArray<SKDownload *> *)downloads NS_AVAILABLE(10_8, 6_0);
+
+// Asynchronous.  Cancel downloads (SKDownload)
+- (void)cancelDownloads:(NSArray<SKDownload *> *)downloads NS_AVAILABLE(10_8, 6_0);
 
 // Observers are not retained.  The transactions array will only be synchronized with the server while the queue has observers.  This may require that the user authenticate.
-- (void) addTransactionObserver:(id <SKPaymentTransactionObserver>)observer NS_AVAILABLE_MAC(10_7);
-- (void) removeTransactionObserver:(id <SKPaymentTransactionObserver>)observer NS_AVAILABLE_MAC(10_7);
+- (void)addTransactionObserver:(id <SKPaymentTransactionObserver>)observer NS_AVAILABLE(10_7, 3_0);
+- (void)removeTransactionObserver:(id <SKPaymentTransactionObserver>)observer NS_AVAILABLE(10_7, 3_0);
 
 // Array of unfinished SKPaymentTransactions.  Only valid while the queue has observers.  Updated asynchronously.
-@property(nonatomic, readonly) NSArray<SKPaymentTransaction *> *transactions NS_AVAILABLE_MAC(10_7);
-
-//
-- (void) startDownloads:(NSArray <SKDownload *> *)downloads NS_AVAILABLE_MAC(10_8);
-- (void) pauseDownloads:(NSArray <SKDownload *> *)downloads NS_AVAILABLE_MAC(10_8);
-- (void) resumeDownloads:(NSArray <SKDownload *> *)downloads NS_AVAILABLE_MAC(10_8);
-- (void) cancelDownloads:(NSArray <SKDownload *> *)downloads NS_AVAILABLE_MAC(10_8);
+@property(nonatomic, readonly) NSArray<SKPaymentTransaction *> *transactions NS_AVAILABLE(10_7, 3_0);
 
 @end
 
@@ -57,22 +60,24 @@
 @protocol SKPaymentTransactionObserver <NSObject>
 @required
 // Sent when the transaction array has changed (additions or state changes).  Client should check state of transactions and finish as appropriate.
-- (void) paymentQueue:(SKPaymentQueue *)queue updatedTransactions:(NSArray <SKPaymentTransaction *> *)transactions NS_AVAILABLE_MAC(10_7);
+- (void)paymentQueue:(SKPaymentQueue *)queue updatedTransactions:(NSArray<SKPaymentTransaction *> *)transactions NS_AVAILABLE(10_7, 3_0);
 
 @optional
 // Sent when transactions are removed from the queue (via finishTransaction:).
-- (void) paymentQueue:(SKPaymentQueue *)queue removedTransactions:(NSArray <SKPaymentTransaction *> *)transactions NS_AVAILABLE_MAC(10_7);
+- (void)paymentQueue:(SKPaymentQueue *)queue removedTransactions:(NSArray<SKPaymentTransaction *> *)transactions NS_AVAILABLE(10_7, 3_0);
 
 // Sent when an error is encountered while adding transactions from the user's purchase history back to the queue.
-- (void) paymentQueue:(SKPaymentQueue *)queue restoreCompletedTransactionsFailedWithError:(NSError *)error NS_AVAILABLE_MAC(10_7);
+- (void)paymentQueue:(SKPaymentQueue *)queue restoreCompletedTransactionsFailedWithError:(NSError *)error NS_AVAILABLE(10_7, 3_0);
 
 // Sent when all transactions from the user's purchase history have successfully been added back to the queue.
-- (void) paymentQueueRestoreCompletedTransactionsFinished:(SKPaymentQueue *)queue NS_AVAILABLE_MAC(10_7);
+- (void)paymentQueueRestoreCompletedTransactionsFinished:(SKPaymentQueue *)queue NS_AVAILABLE(10_7, 3_0);
 
 // Sent when the download state has changed.
-- (void) paymentQueue:(SKPaymentQueue *)queue updatedDownloads:(NSArray <SKDownload *> *)downloads NS_AVAILABLE_MAC(10_8);
+- (void)paymentQueue:(SKPaymentQueue *)queue updatedDownloads:(NSArray<SKDownload *> *)downloads NS_AVAILABLE(10_8, 6_0);
+
+// Sent when a user initiates an IAP buy from the App Store
+- (BOOL)paymentQueue:(SKPaymentQueue *)queue shouldAddStorePayment:(SKPayment *)payment forProduct:(SKProduct *)product NS_SWIFT_NAME(paymentQueue(_:shouldAddStorePayment:for:)) NS_AVAILABLE_IOS(11_0);
 
 @end
 
 NS_ASSUME_NONNULL_END
-
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKPaymentTransaction.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKPaymentTransaction.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKPaymentTransaction.h	2018-03-01 02:05:28.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKPaymentTransaction.h	2018-05-15 12:08:03.000000000 -0700
@@ -8,46 +8,46 @@
 #import <Foundation/Foundation.h>
 #import <StoreKit/StoreKitDefines.h>
 
-@class SKPayment;
 @class SKDownload;
+@class SKPayment;
 
 typedef NS_ENUM(NSInteger, SKPaymentTransactionState) {
-    SKPaymentTransactionStatePurchasing,                                // Transaction is being added to the server queue.
-    SKPaymentTransactionStatePurchased,                                 // Transaction is in queue, user has been charged.  Client should complete the transaction.
-    SKPaymentTransactionStateFailed,                                    // Transaction was cancelled or failed before being added to the server queue.
-    SKPaymentTransactionStateRestored,                                  // Transaction was restored from user's purchase history.  Client should complete the transaction.
-    SKPaymentTransactionStateDeferred NS_ENUM_AVAILABLE_MAC(10_10),     // Transaction is neither purchased nor failed, yet.
-} NS_AVAILABLE_MAC(10_7);
+    SKPaymentTransactionStatePurchasing,    // Transaction is being added to the server queue.
+    SKPaymentTransactionStatePurchased,     // Transaction is in queue, user has been charged.  Client should complete the transaction.
+    SKPaymentTransactionStateFailed,        // Transaction was cancelled or failed before being added to the server queue.
+    SKPaymentTransactionStateRestored,      // Transaction was restored from user's purchase history.  Client should complete the transaction.
+    SKPaymentTransactionStateDeferred NS_ENUM_AVAILABLE(10_10, 8_0),   // The transaction is in the queue, but its final status is pending external action.
+} NS_AVAILABLE(10_7, 3_0);
 
 NS_ASSUME_NONNULL_BEGIN
 
-// Model object representing a transaction with the server
-SK_EXTERN_CLASS_AVAILABLE(10_7)
-@interface SKPaymentTransaction : NSObject
-{
+SK_EXTERN_CLASS_AVAILABLE(10_7, 3_0) @interface SKPaymentTransaction : NSObject {
 @private
     id _internal;
 }
 
-// Only set if state is SKPaymentTransactionStateFailed
-@property(nonatomic, readonly, nullable) NSError *error NS_AVAILABLE_MAC(10_7);
+// Only set if state is SKPaymentTransactionFailed
+@property(nonatomic, readonly, nullable) NSError *error NS_AVAILABLE(10_7, 3_0);
 
 // Only valid if state is SKPaymentTransactionStateRestored.
-@property(nonatomic, readonly, nullable) SKPaymentTransaction *originalTransaction NS_AVAILABLE_MAC(10_7);
+@property(nonatomic, readonly, nullable) SKPaymentTransaction *originalTransaction NS_AVAILABLE(10_7, 3_0);
 
-@property(nonatomic, readonly) SKPayment *payment NS_AVAILABLE_MAC(10_7);
+@property(nonatomic, readonly) SKPayment *payment NS_AVAILABLE(10_7, 3_0);
+
+// Available downloads (SKDownload) for this transaction
+@property(nonatomic, readonly) NSArray<SKDownload *> *downloads NS_AVAILABLE(10_8, 6_0);
 
 // The date when the transaction was added to the server queue.  Only valid if state is SKPaymentTransactionStatePurchased or SKPaymentTransactionStateRestored.
-@property(nonatomic, readonly, nullable) NSDate *transactionDate NS_AVAILABLE_MAC(10_7);
+@property(nonatomic, readonly, nullable) NSDate *transactionDate NS_AVAILABLE(10_7, 3_0);
 
 // The unique server-provided identifier.  Only valid if state is SKPaymentTransactionStatePurchased or SKPaymentTransactionStateRestored.
-@property(nonatomic, readonly, nullable) NSString *transactionIdentifier NS_AVAILABLE_MAC(10_7);
+@property(nonatomic, readonly, nullable) NSString *transactionIdentifier NS_AVAILABLE(10_7, 3_0);
 
-// Array of SKDownload objects
-// Only valid if state is SKPaymentTransactionStatePurchased or SKPaymentTransactionStateRestored.
-@property(nonatomic, readonly) NSArray<SKDownload *> *downloads NS_AVAILABLE_MAC(10_8);
+// Only valid if state is SKPaymentTransactionStatePurchased.
+@property(nonatomic, readonly, nullable) NSData *transactionReceipt NS_DEPRECATED_IOS(3_0, 7_0, "Use -[NSBundle appStoreReceiptURL]");
 
-@property(nonatomic, readonly) SKPaymentTransactionState transactionState NS_AVAILABLE_MAC(10_7);
+@property(nonatomic, readonly) SKPaymentTransactionState transactionState NS_AVAILABLE(10_7, 3_0);
 
 @end
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProduct.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProduct.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProduct.h	2018-03-01 02:05:28.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProduct.h	2018-05-15 12:08:03.000000000 -0700
@@ -15,13 +15,11 @@
     SKProductPeriodUnitWeek,
     SKProductPeriodUnitMonth,
     SKProductPeriodUnitYear
-} NS_SWIFT_NAME(SKProduct.PeriodUnit);
+} NS_SWIFT_NAME(SKProduct.PeriodUnit) NS_AVAILABLE(10_13_2, 11_2);
 
 NS_ASSUME_NONNULL_BEGIN
 
-SK_EXTERN_CLASS_AVAILABLE(10_13_2)
-@interface SKProductSubscriptionPeriod : NSObject
-{
+SK_EXTERN_CLASS_AVAILABLE(10_13_2, 11_2) @interface SKProductSubscriptionPeriod : NSObject {
 @private
     id _internal;
 }
@@ -32,35 +30,37 @@
 
 @end
 
-SK_EXTERN_CLASS_AVAILABLE(10_7)
-@interface SKProduct : NSObject
-{
+SK_EXTERN_CLASS_AVAILABLE(10_7, 3_0) @interface SKProduct : NSObject {
 @private
     id _internal;
 }
 
-@property(nonatomic, readonly) NSString *localizedDescription NS_AVAILABLE_MAC(10_7);
+@property(nonatomic, readonly) NSString *localizedDescription NS_AVAILABLE(10_7, 3_0);
 
-@property(nonatomic, readonly) NSString *localizedTitle NS_AVAILABLE_MAC(10_7);
+@property(nonatomic, readonly) NSString *localizedTitle NS_AVAILABLE(10_7, 3_0);
 
-@property(nonatomic, readonly) NSDecimalNumber *price NS_AVAILABLE_MAC(10_7);
+@property(nonatomic, readonly) NSDecimalNumber *price NS_AVAILABLE(10_7, 3_0);
 
-@property(nonatomic, readonly) NSLocale *priceLocale NS_AVAILABLE_MAC(10_7);
+@property(nonatomic, readonly) NSLocale *priceLocale NS_AVAILABLE(10_7, 3_0);
 
-@property(nonatomic, readonly) NSString *productIdentifier NS_AVAILABLE_MAC(10_7);
+@property(nonatomic, readonly) NSString *productIdentifier NS_AVAILABLE(10_7, 3_0);
 
-// YES if the product's assets are hosted by the App Store. NO otherwise. 
-@property(nonatomic, readonly) BOOL downloadable NS_AVAILABLE_MAC(10_8);
+// YES if this product has content downloadable using SKDownload
+@property(nonatomic, readonly, getter=isDownloadable) BOOL downloadable NS_AVAILABLE(10_8, 6_0);
 
-// Version string of the product
-@property(nonatomic, readonly) NSString *contentVersion NS_AVAILABLE_MAC(10_8);
+// Sizes in bytes (NSNumber [long long]) of the downloads available for this product
+@property(nonatomic, readonly) NSArray<NSNumber *> *contentLengths NS_DEPRECATED_MAC(10_8, 10_14, "Use [SKProduct downloadContentLengths] instead");
+@property(nonatomic, readonly) NSArray<NSNumber *> *downloadContentLengths NS_AVAILABLE(10_14, 6_0);
 
-// An array of filesizes of the assets associated with the product
-@property(nonatomic, readonly) NSArray<NSNumber *> *contentLengths NS_AVAILABLE_MAC(10_8);
+// Version of the downloadable content
+@property(nonatomic, readonly) NSString *contentVersion NS_DEPRECATED_MAC(10_8, 10_14, "Use [SKProduct downloadContentVersion] instead");
+@property(nonatomic, readonly) NSString *downloadContentVersion NS_AVAILABLE(10_14, 6_0);
 
-@property(nonatomic, readonly, nullable) SKProductSubscriptionPeriod *subscriptionPeriod NS_AVAILABLE_MAC(10_13_2);
+@property(nonatomic, readonly, nullable) SKProductSubscriptionPeriod *subscriptionPeriod NS_AVAILABLE(10_13_2, 11_2);
 
-@property(nonatomic, readonly, nullable) SKProductDiscount *introductoryPrice NS_AVAILABLE_MAC(10_13_2);
+@property(nonatomic, readonly, nullable) SKProductDiscount *introductoryPrice NS_AVAILABLE(10_13_2, 11_2);
+
+@property(nonatomic, readonly, nullable) NSString *subscriptionGroupIdentifier NS_AVAILABLE(10_14, 12_0);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductDiscount.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductDiscount.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductDiscount.h	2018-03-01 02:05:28.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductDiscount.h	2018-05-15 12:08:03.000000000 -0700
@@ -14,25 +14,24 @@
     SKProductDiscountPaymentModePayAsYouGo,
     SKProductDiscountPaymentModePayUpFront,
     SKProductDiscountPaymentModeFreeTrial
-} NS_SWIFT_NAME(SKProductDiscount.PaymentMode);
+} NS_SWIFT_NAME(SKProductDiscount.PaymentMode) NS_AVAILABLE(10_13_2, 11_2);
 
 NS_ASSUME_NONNULL_BEGIN
 
-SK_EXTERN_CLASS_AVAILABLE(10_13_2) @interface SKProductDiscount : NSObject
-{
+SK_EXTERN_CLASS_AVAILABLE(10_13_2, 11_2) @interface SKProductDiscount : NSObject {
 @private
     id _internal;
 }
 
-@property(nonatomic, readonly) NSDecimalNumber *price;
+@property(nonatomic, readonly) NSDecimalNumber *price NS_AVAILABLE(10_13_2, 11_2);
 
-@property(nonatomic, readonly) NSLocale *priceLocale;
+@property(nonatomic, readonly) NSLocale *priceLocale NS_AVAILABLE(10_13_2, 11_2);
 
-@property(nonatomic, readonly) SKProductSubscriptionPeriod *subscriptionPeriod;
+@property(nonatomic, readonly) SKProductSubscriptionPeriod *subscriptionPeriod NS_AVAILABLE(10_13_2, 11_2);
 
-@property(nonatomic, readonly) NSUInteger numberOfPeriods;
+@property(nonatomic, readonly) NSUInteger numberOfPeriods NS_AVAILABLE(10_13_2, 11_2);
 
-@property(nonatomic, readonly) SKProductDiscountPaymentMode paymentMode;
+@property(nonatomic, readonly) SKProductDiscountPaymentMode paymentMode NS_AVAILABLE(10_13_2, 11_2);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductsRequest.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductsRequest.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductsRequest.h	2018-03-01 02:05:28.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductsRequest.h	2018-05-15 12:08:03.000000000 -0700
@@ -7,8 +7,7 @@
 
 #import <StoreKit/SKRequest.h>
 
-
-@class SKProductsRequest, SKProductsResponse, SKProduct;
+@class SKProduct, SKProductsRequest, SKProductsResponse;
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -16,39 +15,35 @@
 
 @required
 // Sent immediately before -requestDidFinish:
-- (void)productsRequest:(SKProductsRequest *)request didReceiveResponse:(SKProductsResponse *)response NS_AVAILABLE_MAC(10_7);
+- (void)productsRequest:(SKProductsRequest *)request didReceiveResponse:(SKProductsResponse *)response NS_AVAILABLE(10_7, 3_0);
 
 @end
 
 
 // request information about products for your application
-SK_EXTERN_CLASS_AVAILABLE(10_7)
-@interface SKProductsRequest : SKRequest
-{
+SK_EXTERN_CLASS_AVAILABLE(10_7, 3_0) @interface SKProductsRequest : SKRequest {
 @private
     id _productsRequestInternal;
 }
 
 // Set of string product identifiers
-- (instancetype)initWithProductIdentifiers:(NSSet<NSString *> *)productIdentifiers NS_AVAILABLE_MAC(10_7);
+- (instancetype)initWithProductIdentifiers:(NSSet<NSString *> *)productIdentifiers NS_AVAILABLE(10_7, 3_0);
 
-@property(nonatomic, weak, nullable) id <SKProductsRequestDelegate> delegate NS_AVAILABLE_MAC(10_7);
+@property(nonatomic, assign, nullable) id <SKProductsRequestDelegate> delegate NS_AVAILABLE(10_7, 3_0);
 
 @end
 
 
-SK_EXTERN_CLASS_AVAILABLE(10_7)
-@interface SKProductsResponse : NSObject
-{
+SK_EXTERN_CLASS_AVAILABLE(10_7, 3_0) @interface SKProductsResponse : NSObject {
 @private
     id _internal;
 }
 
 // Array of SKProduct instances.
-@property(nonatomic, readonly) NSArray<SKProduct *> *products NS_AVAILABLE_MAC(10_7);
+@property(nonatomic, readonly) NSArray<SKProduct *> *products NS_AVAILABLE(10_7, 3_0);
 
 // Array of invalid product identifiers.
-@property(nonatomic, readonly) NSArray<NSString *> *invalidProductIdentifiers NS_AVAILABLE_MAC(10_7);
+@property(nonatomic, readonly) NSArray<NSString *> *invalidProductIdentifiers NS_AVAILABLE(10_7, 3_0);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKReceiptRefreshRequest.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKReceiptRefreshRequest.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKReceiptRefreshRequest.h	2018-03-01 02:05:28.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKReceiptRefreshRequest.h	2018-05-15 12:08:03.000000000 -0700
@@ -11,22 +11,21 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-SK_EXTERN_CLASS_AVAILABLE(10_9)
-@interface SKReceiptRefreshRequest : SKRequest
-{
+SK_EXTERN_CLASS_AVAILABLE(10_9, 7_0) @interface SKReceiptRefreshRequest : SKRequest {
+@private
     NSDictionary *_properties;
 }
 
-- (instancetype)initWithReceiptProperties:(nullable NSDictionary<NSString *, id> *)properties NS_AVAILABLE_MAC(10_9);
-
-@property (nonatomic, readonly, nullable) NSDictionary<NSString *, id> *receiptProperties NS_AVAILABLE_MAC(10_9);
+- (instancetype)initWithReceiptProperties:(nullable NSDictionary<NSString *, id> *)properties NS_AVAILABLE(10_9, 7_0);
+@property (nonatomic, readonly, nullable) NSDictionary<NSString *, id> *receiptProperties NS_AVAILABLE(10_9, 7_0);
 
 @end
 
+SK_EXTERN void SKTerminateForInvalidReceipt(void) NS_AVAILABLE(10_14, 7_1);
 
 // Receipt properties for sandbox testing:
-SK_EXTERN NSString * const SKReceiptPropertyIsExpired  NS_AVAILABLE_MAC(10_9);  // NSNumber BOOL, defaults to NO
-SK_EXTERN NSString * const SKReceiptPropertyIsRevoked  NS_AVAILABLE_MAC(10_9);  // NSNumber BOOL, defaults to NO
-SK_EXTERN NSString * const SKReceiptPropertyIsVolumePurchase  NS_AVAILABLE_MAC(10_9);  // NSNumber BOOL, defaults to NO
+SK_EXTERN NSString * const SKReceiptPropertyIsExpired NS_AVAILABLE(10_9, 7_0);  // NSNumber BOOL, defaults to NO
+SK_EXTERN NSString * const SKReceiptPropertyIsRevoked NS_AVAILABLE(10_9, 7_0);  // NSNumber BOOL, defaults to NO
+SK_EXTERN NSString * const SKReceiptPropertyIsVolumePurchase NS_AVAILABLE(10_9, 7_0);  // NSNumber BOOL, defaults to NO
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKRequest.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKRequest.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKRequest.h	2018-03-01 02:05:28.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKRequest.h	2018-05-15 12:08:03.000000000 -0700
@@ -13,28 +13,27 @@
 @protocol SKRequestDelegate;
 
 // Base class used to fetch data from the store.  Should not be used directly.
-SK_EXTERN_CLASS_AVAILABLE(10_7)
-@interface SKRequest : NSObject
-{
+SK_EXTERN_CLASS_AVAILABLE(10_7, 3_0) @interface SKRequest : NSObject {
 @private
     id _requestInternal;
 }
 
-@property(nonatomic, weak, nullable) id <SKRequestDelegate> delegate NS_AVAILABLE_MAC(10_7);
+@property(nonatomic, assign, nullable) id <SKRequestDelegate> delegate NS_AVAILABLE(10_7, 3_0);
 
 // Cancel the request if it has started.
-- (void)cancel NS_AVAILABLE_MAC(10_7);
+- (void)cancel NS_AVAILABLE(10_7, 3_0);
 
 // Start the request if it has not already been started.
-- (void)start NS_AVAILABLE_MAC(10_7);
+- (void)start NS_AVAILABLE(10_7, 3_0);
 
 @end
 
+
 @protocol SKRequestDelegate <NSObject>
 
 @optional
-- (void)requestDidFinish:(SKRequest *)request NS_AVAILABLE_MAC(10_7);
-- (void)request:(SKRequest *)request didFailWithError:(NSError *)error NS_AVAILABLE_MAC(10_7);
+- (void)requestDidFinish:(SKRequest *)request NS_AVAILABLE(10_7, 3_0);
+- (void)request:(SKRequest *)request didFailWithError:(NSError *)error NS_AVAILABLE(10_7, 3_0);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKStoreReviewController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKStoreReviewController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKStoreReviewController.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKStoreReviewController.h	2018-05-15 12:08:03.000000000 -0700
@@ -0,0 +1,26 @@
+//
+//  SKStoreReviewController.h
+//  StoreKit
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <StoreKit/StoreKitDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/** Controller class to request a review from the current user */
+SK_EXTERN_CLASS_AVAILABLE(10_14, 10_3) __TVOS_UNAVAILABLE @interface SKStoreReviewController : NSObject
+
+/** Request StoreKit to ask the user for an app review. This may or may not show any UI.
+ *
+ *  Given this may not succussfully present an alert to the user, it is not appropriate for use
+ *  from a button or any other user action. For presenting a write review form, a deep link is 
+ *  available to the App Store by appending the query params "action=write-review" to a product URL.
+ */
++ (void)requestReview;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKit.apinotes /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKit.apinotes
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKit.apinotes	2018-03-01 02:05:28.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKit.apinotes	2018-05-15 12:07:31.000000000 -0700
@@ -9,3 +9,11 @@
 Tags:
 - Name: SKErrorCode
   NSErrorDomain: SKErrorDomain
+SwiftVersions:
+- Version: 4
+  Classes:
+  - Name: SKProduct
+    Properties:
+    - Name: 'downloadable'
+      PropertyKind: Instance
+      SwiftName: 'downloadable'
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKit.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKit.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKit.h	2018-03-01 02:05:28.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKit.h	2018-05-15 12:08:03.000000000 -0700
@@ -14,5 +14,6 @@
 #import <StoreKit/SKProductsRequest.h>
 #import <StoreKit/SKReceiptRefreshRequest.h>
 #import <StoreKit/SKRequest.h>
+#import <StoreKit/SKStoreReviewController.h>
 #import <StoreKit/SKDownload.h>
 #import <StoreKit/StoreKitDefines.h>
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKitDefines.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKitDefines.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKitDefines.h	2018-03-01 02:05:28.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKitDefines.h	2018-05-15 12:08:03.000000000 -0700
@@ -12,4 +12,6 @@
 #endif
 
 #define	SK_EXTERN_CLASS	__attribute__((visibility("default")))
-#define SK_EXTERN_CLASS_AVAILABLE(version) __attribute__((visibility("default"))) NS_CLASS_AVAILABLE_MAC(version)
+#define SK_EXTERN_CLASS_AVAILABLE(_mac, _ios) __attribute__((visibility("default"))) NS_CLASS_AVAILABLE(_mac, _ios)
+#define SK_EXTERN_CLASS_AVAILABLE_MAC(version) __attribute__((visibility("default"))) NS_CLASS_AVAILABLE_MAC(version)
+#define SK_EXTERN_CLASS_AVAILABLE_IOS(version) __attribute__((visibility("default"))) NS_CLASS_AVAILABLE_IOS(version)

```