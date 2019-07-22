#StoreKit.framework

``` diff
diff -ruN /tmp/33810-18733/StoreKit.framework/Headers/SKDownload.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKDownload.h
--- /tmp/33810-18733/StoreKit.framework/Headers/SKDownload.h	2019-07-22 14:17:10.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKDownload.h	2019-07-08 19:11:43.000000000 -0500
@@ -19,9 +19,9 @@
     SKDownloadStateFinished,    // Download is finished, content is available
     SKDownloadStateFailed,      // Download failed
     SKDownloadStateCancelled,   // Download was cancelled
-} API_AVAILABLE(macos(10.8), ios(6.0));
+} NS_AVAILABLE(10_8, 6_0);
 
-SK_EXTERN NSTimeInterval SKDownloadTimeRemainingUnknown API_AVAILABLE(macos(10.14), ios(6.0));
+SK_EXTERN NSTimeInterval SKDownloadTimeRemainingUnknown NS_AVAILABLE(10_14, 6_0);
 
 SK_EXTERN_CLASS_AVAILABLE(10_8, 6_0) @interface SKDownload : NSObject {
 @private
@@ -29,7 +29,7 @@
 }
 
 // State of the download
-@property(nonatomic, readonly) SKDownloadState state API_AVAILABLE(macos(10.8), ios(12.0));
+@property(nonatomic, readonly) SKDownloadState state NS_AVAILABLE(10_8, 12_0);
 @property(nonatomic, readonly) SKDownloadState downloadState NS_DEPRECATED_IOS(6_0, 12_0, "Use [SKDownload state] instead");
 
 // Total size of the content, in bytes
@@ -40,25 +40,25 @@
 #endif
 
 // Identifier for this content
-@property(nonatomic, readonly) NSString *contentIdentifier API_AVAILABLE(macos(10.8), ios(6.0));
+@property(nonatomic, readonly) NSString *contentIdentifier NS_AVAILABLE(10_8, 6_0);
 
 // Location of the content data, if state is SKDownloadStateFinished
-@property(nonatomic, readonly, nullable) NSURL *contentURL API_AVAILABLE(macos(10.8), ios(6.0));
+@property(nonatomic, readonly, nullable) NSURL *contentURL NS_AVAILABLE(10_8, 6_0);
 
 // Content version
-@property(nonatomic, readonly) NSString *contentVersion API_AVAILABLE(macos(10.8), ios(6.0));
+@property(nonatomic, readonly) NSString *contentVersion NS_AVAILABLE(10_8, 6_0);
 
 // Failure error, if state is SKDownloadStateFailed
-@property(nonatomic, readonly, nullable) NSError *error API_AVAILABLE(macos(10.8), ios(6.0));
+@property(nonatomic, readonly, nullable) NSError *error NS_AVAILABLE(10_8, 6_0);
 
 // Overall progress for the download [0..1]
-@property(nonatomic, readonly) float progress API_AVAILABLE(macos(10.8), ios(6.0));
+@property(nonatomic, readonly) float progress NS_AVAILABLE(10_8, 6_0);
 
 // Estimated time remaining to complete the download, in seconds.  Value is SKDownloadTimeRemainingUnknown if estimate is unknownxx.
-@property(nonatomic, readonly) NSTimeInterval timeRemaining API_AVAILABLE(macos(10.8), ios(6.0));
+@property(nonatomic, readonly) NSTimeInterval timeRemaining NS_AVAILABLE(10_8, 6_0);
 
 // Transaction for this download
-@property(nonatomic, readonly) SKPaymentTransaction *transaction API_AVAILABLE(macos(10.11), ios(6.0));
+@property(nonatomic, readonly) SKPaymentTransaction *transaction NS_AVAILABLE(10_11, 6_0);
 
 
 + (nullable NSURL *)contentURLForProductID:(NSString *)productID NS_AVAILABLE_MAC(10_8);
diff -ruN /tmp/33810-18733/StoreKit.framework/Headers/SKError.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKError.h
--- /tmp/33810-18733/StoreKit.framework/Headers/SKError.h	2019-07-22 14:17:10.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKError.h	2019-07-08 19:11:43.000000000 -0500
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-SK_EXTERN NSString * const SKErrorDomain API_AVAILABLE(macos(10.7), ios(3.0));
+SK_EXTERN NSString * const SKErrorDomain NS_AVAILABLE(10_7, 3_0);
 
 // error codes for the SKErrorDomain
 typedef NS_ENUM(NSInteger,SKErrorCode) {
@@ -23,12 +23,12 @@
     SKErrorCloudServicePermissionDenied NS_ENUM_AVAILABLE(NA, 9_3),           // user has not allowed access to cloud service information
     SKErrorCloudServiceNetworkConnectionFailed NS_ENUM_AVAILABLE(NA, 9_3),    // the device could not connect to the nework
     SKErrorCloudServiceRevoked NS_ENUM_AVAILABLE(NA, 10_3),                   // user has revoked permission to use this cloud service
-    SKErrorPrivacyAcknowledgementRequired API_AVAILABLE(macos(10.14_4), ios(12.2)),   // The user needs to acknowledge Apple's privacy policy
-    SKErrorUnauthorizedRequestData API_AVAILABLE(macos(10.14_4), ios(12.2)),          // The app is attempting to use SKPayment's requestData property, but does not have the appropriate entitlement
-    SKErrorInvalidOfferIdentifier API_AVAILABLE(macos(10.14_4), ios(12.2)),           // The specified subscription offer identifier is not valid
-    SKErrorInvalidSignature API_AVAILABLE(macos(10.14_4), ios(12.2)),                 // The cryptographic signature provided is not valid
-    SKErrorMissingOfferParams API_AVAILABLE(macos(10.14_4), ios(12.2)),               // One or more parameters from SKPaymentDiscount is missing
-    SKErrorInvalidOfferPrice API_AVAILABLE(macos(10.14_4), ios(12.2)),                // The price of the selected offer is not valid (e.g. lower than the current base subscription price)
+    SKErrorPrivacyAcknowledgementRequired NS_ENUM_AVAILABLE(10_14_4, 12_2),   // The user needs to acknowledge Apple's privacy policy
+    SKErrorUnauthorizedRequestData NS_ENUM_AVAILABLE(10_14_4, 12_2),          // The app is attempting to use SKPayment's requestData property, but does not have the appropriate entitlement
+    SKErrorInvalidOfferIdentifier NS_ENUM_AVAILABLE(10_14_4, 12_2),           // The specified subscription offer identifier is not valid
+    SKErrorInvalidSignature NS_ENUM_AVAILABLE(10_14_4, 12_2),                 // The cryptographic signature provided is not valid
+    SKErrorMissingOfferParams NS_ENUM_AVAILABLE(10_14_4, 12_2),               // One or more parameters from SKPaymentDiscount is missing
+    SKErrorInvalidOfferPrice NS_ENUM_AVAILABLE(10_14_4, 12_2),                // The price of the selected offer is not valid (e.g. lower than the current base subscription price)
 };
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/33810-18733/StoreKit.framework/Headers/SKPayment.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKPayment.h
--- /tmp/33810-18733/StoreKit.framework/Headers/SKPayment.h	2019-07-22 14:17:10.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKPayment.h	2019-07-08 19:11:43.000000000 -0500
@@ -18,39 +18,39 @@
     id _internal;
 }
 
-+ (instancetype)paymentWithProduct:(SKProduct *)product API_AVAILABLE(macos(10.7), ios(3.0));
++ (instancetype)paymentWithProduct:(SKProduct *)product NS_AVAILABLE(10_7, 3_0);
 
 + (id)paymentWithProductIdentifier:(NSString *)identifier NS_DEPRECATED_IOS(3_0, 5_0, "Use +paymentWithProduct: after fetching the available products using SKProductsRequest");
 
 // Identifier agreed upon with the store.  Required.
-@property(nonatomic, copy, readonly) NSString *productIdentifier API_AVAILABLE(macos(10.7), ios(3.0));
+@property(nonatomic, copy, readonly) NSString *productIdentifier NS_AVAILABLE(10_7, 3_0);
 
 // Payment request data agreed upon with the store.  Optional.
-@property(nonatomic, copy, readonly, nullable) NSData *requestData API_AVAILABLE(macos(10.7), ios(3.0));
+@property(nonatomic, copy, readonly, nullable) NSData *requestData NS_AVAILABLE(10_7, 3_0);
 
 // default: 1.  Must be at least 1.
-@property(nonatomic, readonly) NSInteger quantity API_AVAILABLE(macos(10.7), ios(3.0));
+@property(nonatomic, readonly) NSInteger quantity NS_AVAILABLE(10_7, 3_0);
 
 // Application-specific user identifier.  Optional.
-@property(nonatomic, copy, readonly, nullable) NSString *applicationUsername API_AVAILABLE(macos(10.9), ios(7.0));
+@property(nonatomic, copy, readonly, nullable) NSString *applicationUsername NS_AVAILABLE(10_9, 7_0);
 
 // Force an "ask to buy" flow for this payment, in the sandbox
-@property(nonatomic, readonly) BOOL simulatesAskToBuyInSandbox API_AVAILABLE(macos(10.14), ios(8.3));
+@property(nonatomic, readonly) BOOL simulatesAskToBuyInSandbox NS_AVAILABLE(10_14, 8_3);
 
 // The relevant data for specifying a discount to be applied to this payment. Optional.
-@property(nonatomic, copy, readonly, nullable) SKPaymentDiscount *paymentDiscount API_AVAILABLE(macos(10.14_4), ios(12.2));
+@property(nonatomic, copy, readonly, nullable) SKPaymentDiscount *paymentDiscount NS_AVAILABLE(10_14_4, 12_2);
 
 @end
 
 
 SK_EXTERN_CLASS_AVAILABLE(10_7, 3_0) @interface SKMutablePayment : SKPayment
 
-@property(nonatomic, copy, readwrite, nullable) NSString *applicationUsername API_AVAILABLE(macos(10.9), ios(7.0));
-@property(nonatomic, copy, readwrite, nullable) SKPaymentDiscount *paymentDiscount API_AVAILABLE(macos(10.14_4), ios(12.2));
-@property(nonatomic, copy, readwrite) NSString *productIdentifier API_AVAILABLE(macos(10.7), ios(3.0));
-@property(nonatomic, readwrite) NSInteger quantity API_AVAILABLE(macos(10.7), ios(3.0));
-@property(nonatomic, copy, readwrite, nullable) NSData *requestData API_AVAILABLE(macos(10.7), ios(3.0));
-@property(nonatomic, readwrite) BOOL simulatesAskToBuyInSandbox API_AVAILABLE(macos(10.14), ios(8.3));
+@property(nonatomic, copy, readwrite, nullable) NSString *applicationUsername NS_AVAILABLE(10_9, 7_0);
+@property(nonatomic, copy, readwrite, nullable) SKPaymentDiscount *paymentDiscount NS_AVAILABLE(10_14_4, 12_2);
+@property(nonatomic, copy, readwrite) NSString *productIdentifier NS_AVAILABLE(10_7, 3_0);
+@property(nonatomic, readwrite) NSInteger quantity NS_AVAILABLE(10_7, 3_0);
+@property(nonatomic, copy, readwrite, nullable) NSData *requestData NS_AVAILABLE(10_7, 3_0);
+@property(nonatomic, readwrite) BOOL simulatesAskToBuyInSandbox NS_AVAILABLE(10_14, 8_3);
 
 @end
 
diff -ruN /tmp/33810-18733/StoreKit.framework/Headers/SKPaymentQueue.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKPaymentQueue.h
--- /tmp/33810-18733/StoreKit.framework/Headers/SKPaymentQueue.h	2019-07-22 14:17:10.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKPaymentQueue.h	2019-07-11 10:29:12.000000000 -0500
@@ -22,37 +22,37 @@
     id _internal;
 }
 
-+ (instancetype)defaultQueue API_AVAILABLE(macos(10.7), ios(3.0));
++ (instancetype)defaultQueue NS_AVAILABLE(10_7, 3_0);
 
 // NO if this device is not able or allowed to make payments
-+ (BOOL)canMakePayments API_AVAILABLE(macos(10.7), ios(3.0));
++ (BOOL)canMakePayments NS_AVAILABLE(10_7, 3_0);
 
 // Asynchronous.  Add a payment to the server queue.  The payment is copied to add an SKPaymentTransaction to the transactions array.  The same payment can be added multiple times to create multiple transactions.
-- (void)addPayment:(SKPayment *)payment API_AVAILABLE(macos(10.7), ios(3.0));
+- (void)addPayment:(SKPayment *)payment NS_AVAILABLE(10_7, 3_0);
 
 // Asynchronous.  Will add completed transactions for the current user back to the queue to be re-completed.  User will be asked to authenticate.  Observers will receive 0 or more -paymentQueue:updatedTransactions:, followed by either -paymentQueueRestoreCompletedTransactionsFinished: on success or -paymentQueue:restoreCompletedTransactionsFailedWithError: on failure.  In the case of partial success, some transactions may still be delivered.
-- (void)restoreCompletedTransactions  API_AVAILABLE(macos(10.7), ios(3.0));
-- (void)restoreCompletedTransactionsWithApplicationUsername:(nullable NSString *)username API_AVAILABLE(macos(10.9), ios(7.0));
+- (void)restoreCompletedTransactions  NS_AVAILABLE(10_7, 3_0);
+- (void)restoreCompletedTransactionsWithApplicationUsername:(nullable NSString *)username NS_AVAILABLE(10_9, 7_0);
 
 // Asynchronous.  Remove a finished (i.e. failed or completed) transaction from the queue.  Attempting to finish a purchasing transaction will throw an exception.
-- (void)finishTransaction:(SKPaymentTransaction *)transaction API_AVAILABLE(macos(10.7), ios(3.0));
+- (void)finishTransaction:(SKPaymentTransaction *)transaction NS_AVAILABLE(10_7, 3_0);
 
 // Asynchronous.  Start the given downloads (SKDownload).
-- (void)startDownloads:(NSArray<SKDownload *> *)downloads API_AVAILABLE(macos(10.8), ios(6.0));
+- (void)startDownloads:(NSArray<SKDownload *> *)downloads NS_AVAILABLE(10_8, 6_0);
 
 // Asynchronous.  Pause/resume downloads (SKDownload).
-- (void)pauseDownloads:(NSArray<SKDownload *> *)downloads API_AVAILABLE(macos(10.8), ios(6.0));
-- (void)resumeDownloads:(NSArray<SKDownload *> *)downloads API_AVAILABLE(macos(10.8), ios(6.0));
+- (void)pauseDownloads:(NSArray<SKDownload *> *)downloads NS_AVAILABLE(10_8, 6_0);
+- (void)resumeDownloads:(NSArray<SKDownload *> *)downloads NS_AVAILABLE(10_8, 6_0);
 
 // Asynchronous.  Cancel downloads (SKDownload)
-- (void)cancelDownloads:(NSArray<SKDownload *> *)downloads API_AVAILABLE(macos(10.8), ios(6.0));
+- (void)cancelDownloads:(NSArray<SKDownload *> *)downloads NS_AVAILABLE(10_8, 6_0);
 
 // Observers are not retained.  The transactions array will only be synchronized with the server while the queue has observers.  This may require that the user authenticate.
-- (void)addTransactionObserver:(id <SKPaymentTransactionObserver>)observer API_AVAILABLE(macos(10.7), ios(3.0));
-- (void)removeTransactionObserver:(id <SKPaymentTransactionObserver>)observer API_AVAILABLE(macos(10.7), ios(3.0));
+- (void)addTransactionObserver:(id <SKPaymentTransactionObserver>)observer NS_AVAILABLE(10_7, 3_0);
+- (void)removeTransactionObserver:(id <SKPaymentTransactionObserver>)observer NS_AVAILABLE(10_7, 3_0);
 
 // Array of unfinished SKPaymentTransactions.  Only valid while the queue has observers.  Updated asynchronously.
-@property(nonatomic, readonly) NSArray<SKPaymentTransaction *> *transactions API_AVAILABLE(macos(10.7), ios(3.0));
+@property(nonatomic, readonly) NSArray<SKPaymentTransaction *> *transactions NS_AVAILABLE(10_7, 3_0);
 
 @end
 
@@ -60,20 +60,20 @@
 @protocol SKPaymentTransactionObserver <NSObject>
 @required
 // Sent when the transaction array has changed (additions or state changes).  Client should check state of transactions and finish as appropriate.
-- (void)paymentQueue:(SKPaymentQueue *)queue updatedTransactions:(NSArray<SKPaymentTransaction *> *)transactions API_AVAILABLE(macos(10.7), ios(3.0));
+- (void)paymentQueue:(SKPaymentQueue *)queue updatedTransactions:(NSArray<SKPaymentTransaction *> *)transactions NS_AVAILABLE(10_7, 3_0);
 
 @optional
 // Sent when transactions are removed from the queue (via finishTransaction:).
-- (void)paymentQueue:(SKPaymentQueue *)queue removedTransactions:(NSArray<SKPaymentTransaction *> *)transactions API_AVAILABLE(macos(10.7), ios(3.0));
+- (void)paymentQueue:(SKPaymentQueue *)queue removedTransactions:(NSArray<SKPaymentTransaction *> *)transactions NS_AVAILABLE(10_7, 3_0);
 
 // Sent when an error is encountered while adding transactions from the user's purchase history back to the queue.
-- (void)paymentQueue:(SKPaymentQueue *)queue restoreCompletedTransactionsFailedWithError:(NSError *)error API_AVAILABLE(macos(10.7), ios(3.0));
+- (void)paymentQueue:(SKPaymentQueue *)queue restoreCompletedTransactionsFailedWithError:(NSError *)error NS_AVAILABLE(10_7, 3_0);
 
 // Sent when all transactions from the user's purchase history have successfully been added back to the queue.
-- (void)paymentQueueRestoreCompletedTransactionsFinished:(SKPaymentQueue *)queue API_AVAILABLE(macos(10.7), ios(3.0));
+- (void)paymentQueueRestoreCompletedTransactionsFinished:(SKPaymentQueue *)queue NS_AVAILABLE(10_7, 3_0);
 
 // Sent when the download state has changed.
-- (void)paymentQueue:(SKPaymentQueue *)queue updatedDownloads:(NSArray<SKDownload *> *)downloads API_AVAILABLE(macos(10.8), ios(6.0));
+- (void)paymentQueue:(SKPaymentQueue *)queue updatedDownloads:(NSArray<SKDownload *> *)downloads NS_AVAILABLE(10_8, 6_0);
 
 // Sent when a user initiates an IAP buy from the App Store
 - (BOOL)paymentQueue:(SKPaymentQueue *)queue shouldAddStorePayment:(SKPayment *)payment forProduct:(SKProduct *)product NS_SWIFT_NAME(paymentQueue(_:shouldAddStorePayment:for:)) NS_AVAILABLE_IOS(11_0);
diff -ruN /tmp/33810-18733/StoreKit.framework/Headers/SKPaymentTransaction.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKPaymentTransaction.h
--- /tmp/33810-18733/StoreKit.framework/Headers/SKPaymentTransaction.h	2019-07-22 14:17:10.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKPaymentTransaction.h	2019-07-08 19:11:43.000000000 -0500
@@ -16,8 +16,8 @@
     SKPaymentTransactionStatePurchased,     // Transaction is in queue, user has been charged.  Client should complete the transaction.
     SKPaymentTransactionStateFailed,        // Transaction was cancelled or failed before being added to the server queue.
     SKPaymentTransactionStateRestored,      // Transaction was restored from user's purchase history.  Client should complete the transaction.
-    SKPaymentTransactionStateDeferred API_AVAILABLE(macos(10.10), ios(8.0)),   // The transaction is in the queue, but its final status is pending external action.
-} API_AVAILABLE(macos(10.7), ios(3.0));
+    SKPaymentTransactionStateDeferred NS_ENUM_AVAILABLE(10_10, 8_0),   // The transaction is in the queue, but its final status is pending external action.
+} NS_AVAILABLE(10_7, 3_0);
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -27,26 +27,26 @@
 }
 
 // Only set if state is SKPaymentTransactionFailed
-@property(nonatomic, readonly, nullable) NSError *error API_AVAILABLE(macos(10.7), ios(3.0));
+@property(nonatomic, readonly, nullable) NSError *error NS_AVAILABLE(10_7, 3_0);
 
 // Only valid if state is SKPaymentTransactionStateRestored.
-@property(nonatomic, readonly, nullable) SKPaymentTransaction *originalTransaction API_AVAILABLE(macos(10.7), ios(3.0));
+@property(nonatomic, readonly, nullable) SKPaymentTransaction *originalTransaction NS_AVAILABLE(10_7, 3_0);
 
-@property(nonatomic, readonly) SKPayment *payment API_AVAILABLE(macos(10.7), ios(3.0));
+@property(nonatomic, readonly) SKPayment *payment NS_AVAILABLE(10_7, 3_0);
 
 // Available downloads (SKDownload) for this transaction
-@property(nonatomic, readonly) NSArray<SKDownload *> *downloads API_AVAILABLE(macos(10.8), ios(6.0));
+@property(nonatomic, readonly) NSArray<SKDownload *> *downloads NS_AVAILABLE(10_8, 6_0);
 
 // The date when the transaction was added to the server queue.  Only valid if state is SKPaymentTransactionStatePurchased or SKPaymentTransactionStateRestored.
-@property(nonatomic, readonly, nullable) NSDate *transactionDate API_AVAILABLE(macos(10.7), ios(3.0));
+@property(nonatomic, readonly, nullable) NSDate *transactionDate NS_AVAILABLE(10_7, 3_0);
 
 // The unique server-provided identifier.  Only valid if state is SKPaymentTransactionStatePurchased or SKPaymentTransactionStateRestored.
-@property(nonatomic, readonly, nullable) NSString *transactionIdentifier API_AVAILABLE(macos(10.7), ios(3.0));
+@property(nonatomic, readonly, nullable) NSString *transactionIdentifier NS_AVAILABLE(10_7, 3_0);
 
 // Only valid if state is SKPaymentTransactionStatePurchased.
 @property(nonatomic, readonly, nullable) NSData *transactionReceipt NS_DEPRECATED_IOS(3_0, 7_0, "Use -[NSBundle appStoreReceiptURL]");
 
-@property(nonatomic, readonly) SKPaymentTransactionState transactionState API_AVAILABLE(macos(10.7), ios(3.0));
+@property(nonatomic, readonly) SKPaymentTransactionState transactionState NS_AVAILABLE(10_7, 3_0);
 
 @end
 
diff -ruN /tmp/33810-18733/StoreKit.framework/Headers/SKProduct.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProduct.h
--- /tmp/33810-18733/StoreKit.framework/Headers/SKProduct.h	2019-07-22 14:17:10.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProduct.h	2019-07-08 19:11:43.000000000 -0500
@@ -15,7 +15,7 @@
     SKProductPeriodUnitWeek,
     SKProductPeriodUnitMonth,
     SKProductPeriodUnitYear
-} NS_SWIFT_NAME(SKProduct.PeriodUnit) API_AVAILABLE(macos(10.13_2), ios(11.2));
+} NS_SWIFT_NAME(SKProduct.PeriodUnit) NS_AVAILABLE(10_13_2, 11_2);
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -35,15 +35,15 @@
     id _internal;
 }
 
-@property(nonatomic, readonly) NSString *localizedDescription API_AVAILABLE(macos(10.7), ios(3.0));
+@property(nonatomic, readonly) NSString *localizedDescription NS_AVAILABLE(10_7, 3_0);
 
-@property(nonatomic, readonly) NSString *localizedTitle API_AVAILABLE(macos(10.7), ios(3.0));
+@property(nonatomic, readonly) NSString *localizedTitle NS_AVAILABLE(10_7, 3_0);
 
-@property(nonatomic, readonly) NSDecimalNumber *price API_AVAILABLE(macos(10.7), ios(3.0));
+@property(nonatomic, readonly) NSDecimalNumber *price NS_AVAILABLE(10_7, 3_0);
 
-@property(nonatomic, readonly) NSLocale *priceLocale API_AVAILABLE(macos(10.7), ios(3.0));
+@property(nonatomic, readonly) NSLocale *priceLocale NS_AVAILABLE(10_7, 3_0);
 
-@property(nonatomic, readonly) NSString *productIdentifier API_AVAILABLE(macos(10.7), ios(3.0));
+@property(nonatomic, readonly) NSString *productIdentifier NS_AVAILABLE(10_7, 3_0);
 
 // YES if this product has content downloadable using SKDownload
 #if TARGET_OS_OSX
@@ -54,19 +54,19 @@
 
 // Sizes in bytes (NSNumber [long long]) of the downloads available for this product
 @property(nonatomic, readonly) NSArray<NSNumber *> *contentLengths NS_DEPRECATED_MAC(10_8, 10_14, "Use [SKProduct downloadContentLengths] instead");
-@property(nonatomic, readonly) NSArray<NSNumber *> *downloadContentLengths API_AVAILABLE(macos(10.14), ios(6.0));
+@property(nonatomic, readonly) NSArray<NSNumber *> *downloadContentLengths NS_AVAILABLE(10_14, 6_0);
 
 // Version of the downloadable content
 @property(nonatomic, readonly) NSString *contentVersion NS_DEPRECATED_MAC(10_8, 10_14, "Use [SKProduct downloadContentVersion] instead");
-@property(nonatomic, readonly) NSString *downloadContentVersion API_AVAILABLE(macos(10.14), ios(6.0));
+@property(nonatomic, readonly) NSString *downloadContentVersion NS_AVAILABLE(10_14, 6_0);
 
-@property(nonatomic, readonly, nullable) SKProductSubscriptionPeriod *subscriptionPeriod API_AVAILABLE(macos(10.13_2), ios(11.2));
+@property(nonatomic, readonly, nullable) SKProductSubscriptionPeriod *subscriptionPeriod NS_AVAILABLE(10_13_2, 11_2);
 
-@property(nonatomic, readonly, nullable) SKProductDiscount *introductoryPrice API_AVAILABLE(macos(10.13_2), ios(11.2));
+@property(nonatomic, readonly, nullable) SKProductDiscount *introductoryPrice NS_AVAILABLE(10_13_2, 11_2);
 
-@property(nonatomic, readonly, nullable) NSString *subscriptionGroupIdentifier API_AVAILABLE(macos(10.14), ios(12.0));
+@property(nonatomic, readonly, nullable) NSString *subscriptionGroupIdentifier NS_AVAILABLE(10_14, 12_0);
 
-@property(nonatomic, readonly) NSArray<SKProductDiscount *> *discounts API_AVAILABLE(macos(10.14_4), ios(12.2));
+@property(nonatomic, readonly) NSArray<SKProductDiscount *> *discounts NS_AVAILABLE(10_14_4, 12_2);
 
 @end
 
diff -ruN /tmp/33810-18733/StoreKit.framework/Headers/SKProductDiscount.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductDiscount.h
--- /tmp/33810-18733/StoreKit.framework/Headers/SKProductDiscount.h	2019-07-22 14:17:10.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductDiscount.h	2019-07-08 19:11:43.000000000 -0500
@@ -14,12 +14,12 @@
     SKProductDiscountPaymentModePayAsYouGo,
     SKProductDiscountPaymentModePayUpFront,
     SKProductDiscountPaymentModeFreeTrial
-} NS_SWIFT_NAME(SKProductDiscount.PaymentMode) API_AVAILABLE(macos(10.13_2), ios(11.2));
+} NS_SWIFT_NAME(SKProductDiscount.PaymentMode) NS_AVAILABLE(10_13_2, 11_2);
 
 typedef NS_ENUM(NSUInteger, SKProductDiscountType) {
     SKProductDiscountTypeIntroductory,
     SKProductDiscountTypeSubscription,
-} NS_SWIFT_NAME(SKProductDiscount.Type) API_AVAILABLE(macos(10.14_4), ios(12.2));
+} NS_SWIFT_NAME(SKProductDiscount.Type) NS_AVAILABLE(10_14_4, 12_2);
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -28,19 +28,19 @@
     id _internal;
 }
 
-@property(nonatomic, readonly) NSDecimalNumber *price API_AVAILABLE(macos(10.13_2), ios(11.2));
+@property(nonatomic, readonly) NSDecimalNumber *price NS_AVAILABLE(10_13_2, 11_2);
 
-@property(nonatomic, readonly) NSLocale *priceLocale API_AVAILABLE(macos(10.13_2), ios(11.2));
+@property(nonatomic, readonly) NSLocale *priceLocale NS_AVAILABLE(10_13_2, 11_2);
 
-@property(nonatomic, readonly, nullable) NSString *identifier API_AVAILABLE(macos(10.14_4), ios(12.2));
+@property(nonatomic, readonly, nullable) NSString *identifier NS_AVAILABLE(10_14_4, 12_2);
 
-@property(nonatomic, readonly) SKProductSubscriptionPeriod *subscriptionPeriod API_AVAILABLE(macos(10.13_2), ios(11.2));
+@property(nonatomic, readonly) SKProductSubscriptionPeriod *subscriptionPeriod NS_AVAILABLE(10_13_2, 11_2);
 
-@property(nonatomic, readonly) NSUInteger numberOfPeriods API_AVAILABLE(macos(10.13_2), ios(11.2));
+@property(nonatomic, readonly) NSUInteger numberOfPeriods NS_AVAILABLE(10_13_2, 11_2);
 
-@property(nonatomic, readonly) SKProductDiscountPaymentMode paymentMode API_AVAILABLE(macos(10.13_2), ios(11.2));
+@property(nonatomic, readonly) SKProductDiscountPaymentMode paymentMode NS_AVAILABLE(10_13_2, 11_2);
 
-@property(nonatomic, readonly) SKProductDiscountType type API_AVAILABLE(macos(10.14_4), ios(12.2));
+@property(nonatomic, readonly) SKProductDiscountType type NS_AVAILABLE(10_14_4, 12_2);
 
 @end
 
diff -ruN /tmp/33810-18733/StoreKit.framework/Headers/SKProductsRequest.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductsRequest.h
--- /tmp/33810-18733/StoreKit.framework/Headers/SKProductsRequest.h	2019-07-22 14:17:10.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductsRequest.h	2019-07-08 19:11:43.000000000 -0500
@@ -15,7 +15,7 @@
 
 @required
 // Sent immediately before -requestDidFinish:
-- (void)productsRequest:(SKProductsRequest *)request didReceiveResponse:(SKProductsResponse *)response API_AVAILABLE(macos(10.7), ios(3.0));
+- (void)productsRequest:(SKProductsRequest *)request didReceiveResponse:(SKProductsResponse *)response NS_AVAILABLE(10_7, 3_0);
 
 @end
 
@@ -27,9 +27,9 @@
 }
 
 // Set of string product identifiers
-- (instancetype)initWithProductIdentifiers:(NSSet<NSString *> *)productIdentifiers API_AVAILABLE(macos(10.7), ios(3.0));
+- (instancetype)initWithProductIdentifiers:(NSSet<NSString *> *)productIdentifiers NS_AVAILABLE(10_7, 3_0);
 
-@property(nonatomic, weak, nullable) id <SKProductsRequestDelegate> delegate API_AVAILABLE(macos(10.7), ios(3.0));
+@property(nonatomic, weak, nullable) id <SKProductsRequestDelegate> delegate NS_AVAILABLE(10_7, 3_0);
 
 @end
 
@@ -40,10 +40,10 @@
 }
 
 // Array of SKProduct instances.
-@property(nonatomic, readonly) NSArray<SKProduct *> *products API_AVAILABLE(macos(10.7), ios(3.0));
+@property(nonatomic, readonly) NSArray<SKProduct *> *products NS_AVAILABLE(10_7, 3_0);
 
 // Array of invalid product identifiers.
-@property(nonatomic, readonly) NSArray<NSString *> *invalidProductIdentifiers API_AVAILABLE(macos(10.7), ios(3.0));
+@property(nonatomic, readonly) NSArray<NSString *> *invalidProductIdentifiers NS_AVAILABLE(10_7, 3_0);
 
 @end
 
diff -ruN /tmp/33810-18733/StoreKit.framework/Headers/SKReceiptRefreshRequest.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKReceiptRefreshRequest.h
--- /tmp/33810-18733/StoreKit.framework/Headers/SKReceiptRefreshRequest.h	2019-07-22 14:17:10.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKReceiptRefreshRequest.h	2019-07-08 19:11:43.000000000 -0500
@@ -16,16 +16,16 @@
     NSDictionary *_properties;
 }
 
-- (instancetype)initWithReceiptProperties:(nullable NSDictionary<NSString *, id> *)properties API_AVAILABLE(macos(10.9), ios(7.0));
-@property (nonatomic, readonly, nullable) NSDictionary<NSString *, id> *receiptProperties API_AVAILABLE(macos(10.9), ios(7.0));
+- (instancetype)initWithReceiptProperties:(nullable NSDictionary<NSString *, id> *)properties NS_AVAILABLE(10_9, 7_0);
+@property (nonatomic, readonly, nullable) NSDictionary<NSString *, id> *receiptProperties NS_AVAILABLE(10_9, 7_0);
 
 @end
 
-SK_EXTERN void SKTerminateForInvalidReceipt(void) API_AVAILABLE(macos(10.14), ios(7.1));
+SK_EXTERN void SKTerminateForInvalidReceipt(void) NS_AVAILABLE(10_14, 7_1);
 
 // Receipt properties for sandbox testing:
-SK_EXTERN NSString * const SKReceiptPropertyIsExpired API_AVAILABLE(macos(10.9), ios(7.0));  // NSNumber BOOL, defaults to NO
-SK_EXTERN NSString * const SKReceiptPropertyIsRevoked API_AVAILABLE(macos(10.9), ios(7.0));  // NSNumber BOOL, defaults to NO
-SK_EXTERN NSString * const SKReceiptPropertyIsVolumePurchase API_AVAILABLE(macos(10.9), ios(7.0));  // NSNumber BOOL, defaults to NO
+SK_EXTERN NSString * const SKReceiptPropertyIsExpired NS_AVAILABLE(10_9, 7_0);  // NSNumber BOOL, defaults to NO
+SK_EXTERN NSString * const SKReceiptPropertyIsRevoked NS_AVAILABLE(10_9, 7_0);  // NSNumber BOOL, defaults to NO
+SK_EXTERN NSString * const SKReceiptPropertyIsVolumePurchase NS_AVAILABLE(10_9, 7_0);  // NSNumber BOOL, defaults to NO
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/33810-18733/StoreKit.framework/Headers/SKRequest.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKRequest.h
--- /tmp/33810-18733/StoreKit.framework/Headers/SKRequest.h	2019-07-22 14:17:10.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKRequest.h	2019-07-08 19:11:43.000000000 -0500
@@ -18,13 +18,13 @@
     id _requestInternal;
 }
 
-@property(nonatomic, weak, nullable) id <SKRequestDelegate> delegate API_AVAILABLE(macos(10.7), ios(3.0));
+@property(nonatomic, weak, nullable) id <SKRequestDelegate> delegate NS_AVAILABLE(10_7, 3_0);
 
 // Cancel the request if it has started.
-- (void)cancel API_AVAILABLE(macos(10.7), ios(3.0));
+- (void)cancel NS_AVAILABLE(10_7, 3_0);
 
 // Start the request if it has not already been started.
-- (void)start API_AVAILABLE(macos(10.7), ios(3.0));
+- (void)start NS_AVAILABLE(10_7, 3_0);
 
 @end
 
@@ -32,8 +32,8 @@
 @protocol SKRequestDelegate <NSObject>
 
 @optional
-- (void)requestDidFinish:(SKRequest *)request API_AVAILABLE(macos(10.7), ios(3.0));
-- (void)request:(SKRequest *)request didFailWithError:(NSError *)error API_AVAILABLE(macos(10.7), ios(3.0));
+- (void)requestDidFinish:(SKRequest *)request NS_AVAILABLE(10_7, 3_0);
+- (void)request:(SKRequest *)request didFailWithError:(NSError *)error NS_AVAILABLE(10_7, 3_0);
 
 @end
 

```