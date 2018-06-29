#StoreKit.framework
https://github.com/xamarin/xamarin-macios/pull/4367

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKAdNetwork.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKAdNetwork.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKAdNetwork.h	2018-04-25 17:21:31.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKAdNetwork.h	2018-05-30 21:11:05.000000000 -0700
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-SK_EXTERN_CLASS_AVAILABLE(11_3) @interface SKAdNetwork : NSObject
+SK_EXTERN_CLASS_AVAILABLE_IOS(11_3) __TVOS_PROHIBITED @interface SKAdNetwork : NSObject
 
 // Participating apps should call this on launch to complete the install+open action associated with a product view
 + (void)registerAppForAdNetworkAttribution NS_AVAILABLE_IOS(11_3);
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKCloudServiceController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKCloudServiceController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKCloudServiceController.h	2018-04-25 17:21:31.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKCloudServiceController.h	2018-05-30 21:11:05.000000000 -0700
@@ -24,7 +24,7 @@
     SKCloudServiceCapabilityAddToCloudMusicLibrary         = 1 << 8,
 } NS_AVAILABLE_IOS(9_3);
 
-SK_EXTERN_CLASS_AVAILABLE(9_3) @interface SKCloudServiceController : NSObject
+SK_EXTERN_CLASS_AVAILABLE_IOS(9_3) @interface SKCloudServiceController : NSObject
 
 + (SKCloudServiceAuthorizationStatus)authorizationStatus;
 + (void)requestAuthorization:(void(^)(SKCloudServiceAuthorizationStatus status))handler;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKCloudServiceSetupViewController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKCloudServiceSetupViewController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKCloudServiceSetupViewController.h	2018-04-25 17:21:31.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKCloudServiceSetupViewController.h	2018-05-30 21:11:06.000000000 -0700
@@ -17,7 +17,7 @@
 @protocol SKCloudServiceSetupViewControllerDelegate;
 
 /// View controller to allow user to setup iTunes Store account for cloud service, such as Apple Music subscription.
-SK_EXTERN_CLASS_AVAILABLE(10_1) __TVOS_PROHIBITED @interface SKCloudServiceSetupViewController : UIViewController
+SK_EXTERN_CLASS_AVAILABLE_IOS(10_1) __TVOS_PROHIBITED @interface SKCloudServiceSetupViewController : UIViewController
 
 /// Optional delegate.
 @property (nonatomic, nullable, weak) id <SKCloudServiceSetupViewControllerDelegate> delegate;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKDownload.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKDownload.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKDownload.h	2018-04-25 17:21:31.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKDownload.h	2018-05-30 21:11:06.000000000 -0700
@@ -19,39 +19,52 @@
     SKDownloadStateFinished,    // Download is finished, content is available
     SKDownloadStateFailed,      // Download failed
     SKDownloadStateCancelled,   // Download was cancelled
-} NS_AVAILABLE_IOS(6_0);
+} NS_AVAILABLE(10_8, 6_0);
 
-SK_EXTERN NSTimeInterval SKDownloadTimeRemainingUnknown NS_AVAILABLE_IOS(6_0);
+SK_EXTERN NSTimeInterval SKDownloadTimeRemainingUnknown NS_AVAILABLE(10_14, 6_0);
 
-SK_EXTERN_CLASS_AVAILABLE(6_0) @interface SKDownload : NSObject
+SK_EXTERN_CLASS_AVAILABLE(10_8, 6_0) @interface SKDownload : NSObject {
+@private
+    id _internal;
+}
 
 // State of the download
-@property(nonatomic, readonly) SKDownloadState downloadState NS_AVAILABLE_IOS(6_0);
+@property(nonatomic, readonly) SKDownloadState state NS_AVAILABLE(10_8, 12_0);
+@property(nonatomic, readonly) SKDownloadState downloadState NS_DEPRECATED_IOS(6_0, 12_0, "Use [SKDownload state] instead");
 
 // Total size of the content, in bytes
+#if TARGET_OS_OSX
+@property(nonatomic, copy, readonly) NSNumber *contentLength NS_AVAILABLE_MAC(10_8);
+#else
 @property(nonatomic, readonly) long long contentLength NS_AVAILABLE_IOS(6_0);
+#endif
 
 // Identifier for this content
-@property(nonatomic, readonly) NSString *contentIdentifier NS_AVAILABLE_IOS(6_0);
+@property(nonatomic, readonly) NSString *contentIdentifier NS_AVAILABLE(10_8, 6_0);
 
-// Location of the content data, if downloadState is SKDownloadStateFinished
-@property(nonatomic, readonly, nullable) NSURL *contentURL NS_AVAILABLE_IOS(6_0);
+// Location of the content data, if state is SKDownloadStateFinished
+@property(nonatomic, readonly, nullable) NSURL *contentURL NS_AVAILABLE(10_8, 6_0);
 
 // Content version
-@property(nonatomic, readonly) NSString *contentVersion NS_AVAILABLE_IOS(6_0);
+@property(nonatomic, readonly) NSString *contentVersion NS_AVAILABLE(10_8, 6_0);
 
-// Failure error, if downloadState is SKDownloadStateFailed
-@property(nonatomic, readonly, nullable) NSError *error NS_AVAILABLE_IOS(6_0);
+// Failure error, if state is SKDownloadStateFailed
+@property(nonatomic, readonly, nullable) NSError *error NS_AVAILABLE(10_8, 6_0);
 
 // Overall progress for the download [0..1]
-@property(nonatomic, readonly) float progress NS_AVAILABLE_IOS(6_0);
+@property(nonatomic, readonly) float progress NS_AVAILABLE(10_8, 6_0);
 
 // Estimated time remaining to complete the download, in seconds.  Value is SKDownloadTimeRemainingUnknown if estimate is unknownxx.
-@property(nonatomic, readonly) NSTimeInterval timeRemaining NS_AVAILABLE_IOS(6_0);
+@property(nonatomic, readonly) NSTimeInterval timeRemaining NS_AVAILABLE(10_8, 6_0);
 
 // Transaction for this download
-@property(nonatomic, readonly) SKPaymentTransaction *transaction NS_AVAILABLE_IOS(6_0);
+@property(nonatomic, readonly) SKPaymentTransaction *transaction NS_AVAILABLE(10_11, 6_0);
 
+
++ (nullable NSURL *)contentURLForProductID:(NSString *)productID NS_AVAILABLE_MAC(10_8);
+
+// Deletes the content for that identifier from disk
++ (void)deleteContentForProductID:(NSString *)productID NS_AVAILABLE_MAC(10_8);
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKError.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKError.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKError.h	2018-04-25 17:21:31.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKError.h	2018-05-30 21:11:06.000000000 -0700
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-SK_EXTERN NSString * const SKErrorDomain NS_AVAILABLE_IOS(3_0);
+SK_EXTERN NSString * const SKErrorDomain NS_AVAILABLE(10_7, 3_0);
 
 // error codes for the SKErrorDomain
 typedef NS_ENUM(NSInteger,SKErrorCode) {
@@ -19,10 +19,10 @@
     SKErrorPaymentCancelled,                                                  // user cancelled the request, etc.
     SKErrorPaymentInvalid,                                                    // purchase identifier was invalid, etc.
     SKErrorPaymentNotAllowed,                                                 // this device is not allowed to make the payment
-    SKErrorStoreProductNotAvailable,                                          // Product is not available in the current storefront
-    SKErrorCloudServicePermissionDenied NS_ENUM_AVAILABLE_IOS(9_3),           // user has not allowed access to cloud service information
-    SKErrorCloudServiceNetworkConnectionFailed NS_ENUM_AVAILABLE_IOS(9_3),    // the device could not connect to the nework
-    SKErrorCloudServiceRevoked NS_ENUM_AVAILABLE_IOS(10_3),                   // user has revoked permission to use this cloud service
+    SKErrorStoreProductNotAvailable NS_ENUM_AVAILABLE(NA, 3_0),               // Product is not available in the current storefront
+    SKErrorCloudServicePermissionDenied NS_ENUM_AVAILABLE(NA, 9_3),           // user has not allowed access to cloud service information
+    SKErrorCloudServiceNetworkConnectionFailed NS_ENUM_AVAILABLE(NA, 9_3),    // the device could not connect to the nework
+    SKErrorCloudServiceRevoked NS_ENUM_AVAILABLE(NA, 10_3),                   // user has revoked permission to use this cloud service
 };
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKPayment.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKPayment.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKPayment.h	2018-04-25 17:21:31.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKPayment.h	2018-05-30 21:11:06.000000000 -0700
@@ -12,40 +12,40 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-SK_EXTERN_CLASS_AVAILABLE(3_0) @interface SKPayment : NSObject <NSCopying, NSMutableCopying> {
+SK_EXTERN_CLASS_AVAILABLE(10_7, 3_0) @interface SKPayment : NSObject <NSCopying, NSMutableCopying> {
 @private
     id _internal;
 }
 
-+ (instancetype)paymentWithProduct:(SKProduct *)product NS_AVAILABLE_IOS(3_0);
++ (instancetype)paymentWithProduct:(SKProduct *)product NS_AVAILABLE(10_7, 3_0);
 
 + (id)paymentWithProductIdentifier:(NSString *)identifier NS_DEPRECATED_IOS(3_0, 5_0, "Use +paymentWithProduct: after fetching the available products using SKProductsRequest");
 
 // Identifier agreed upon with the store.  Required.
-@property(nonatomic, copy, readonly) NSString *productIdentifier NS_AVAILABLE_IOS(3_0);
+@property(nonatomic, copy, readonly) NSString *productIdentifier NS_AVAILABLE(10_7, 3_0);
 
 // Payment request data agreed upon with the store.  Optional.
-@property(nonatomic, copy, readonly, nullable) NSData *requestData NS_AVAILABLE_IOS(3_0);
+@property(nonatomic, copy, readonly, nullable) NSData *requestData NS_AVAILABLE(10_7, 3_0);
 
 // default: 1.  Must be at least 1.
-@property(nonatomic, readonly) NSInteger quantity NS_AVAILABLE_IOS(3_0);
+@property(nonatomic, readonly) NSInteger quantity NS_AVAILABLE(10_7, 3_0);
 
 // Application-specific user identifier.  Optional.
-@property(nonatomic, copy, readonly, nullable) NSString *applicationUsername NS_AVAILABLE_IOS(7_0);
+@property(nonatomic, copy, readonly, nullable) NSString *applicationUsername NS_AVAILABLE(10_9, 7_0);
 
 // Force an "ask to buy" flow for this payment, in the sandbox
-@property(nonatomic, readonly) BOOL simulatesAskToBuyInSandbox NS_AVAILABLE_IOS(8_3);
+@property(nonatomic, readonly) BOOL simulatesAskToBuyInSandbox NS_AVAILABLE(10_14, 8_3);
 
 @end
 
 
-SK_EXTERN_CLASS_AVAILABLE(3_0) @interface SKMutablePayment : SKPayment
+SK_EXTERN_CLASS_AVAILABLE(10_7, 3_0) @interface SKMutablePayment : SKPayment
 
-@property(nonatomic, copy, readwrite) NSString *applicationUsername NS_AVAILABLE_IOS(7_0);
-@property(nonatomic, copy, readwrite) NSString *productIdentifier NS_AVAILABLE_IOS(3_0);
-@property(nonatomic, readwrite) NSInteger quantity NS_AVAILABLE_IOS(3_0);
-@property(nonatomic, copy, readwrite, nullable) NSData *requestData NS_AVAILABLE_IOS(3_0);
-@property(nonatomic, readwrite) BOOL simulatesAskToBuyInSandbox NS_AVAILABLE_IOS(8_3);
+@property(nonatomic, copy, readwrite, nullable) NSString *applicationUsername NS_AVAILABLE(10_9, 7_0);
+@property(nonatomic, copy, readwrite) NSString *productIdentifier NS_AVAILABLE(10_7, 3_0);
+@property(nonatomic, readwrite) NSInteger quantity NS_AVAILABLE(10_7, 3_0);
+@property(nonatomic, copy, readwrite, nullable) NSData *requestData NS_AVAILABLE(10_7, 3_0);
+@property(nonatomic, readwrite) BOOL simulatesAskToBuyInSandbox NS_AVAILABLE(10_14, 8_3);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKPaymentQueue.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKPaymentQueue.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKPaymentQueue.h	2018-04-27 20:10:25.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKPaymentQueue.h	2018-05-31 01:41:18.000000000 -0700
@@ -17,42 +17,42 @@
 NS_ASSUME_NONNULL_BEGIN
 
 // SKPaymentQueue interacts with the server-side payment queue
-SK_EXTERN_CLASS_AVAILABLE(3_0) @interface SKPaymentQueue : NSObject {
+SK_EXTERN_CLASS_AVAILABLE(10_7, 3_0) @interface SKPaymentQueue : NSObject {
 @private
     id _internal;
 }
 
-+ (instancetype)defaultQueue NS_AVAILABLE_IOS(3_0);
++ (instancetype)defaultQueue NS_AVAILABLE(10_7, 3_0);
 
 // NO if this device is not able or allowed to make payments
-+ (BOOL)canMakePayments NS_AVAILABLE_IOS(3_0);
++ (BOOL)canMakePayments NS_AVAILABLE(10_7, 3_0);
 
 // Asynchronous.  Add a payment to the server queue.  The payment is copied to add an SKPaymentTransaction to the transactions array.  The same payment can be added multiple times to create multiple transactions.
-- (void)addPayment:(SKPayment *)payment NS_AVAILABLE_IOS(3_0);
+- (void)addPayment:(SKPayment *)payment NS_AVAILABLE(10_7, 3_0);
 
 // Asynchronous.  Will add completed transactions for the current user back to the queue to be re-completed.  User will be asked to authenticate.  Observers will receive 0 or more -paymentQueue:updatedTransactions:, followed by either -paymentQueueRestoreCompletedTransactionsFinished: on success or -paymentQueue:restoreCompletedTransactionsFailedWithError: on failure.  In the case of partial success, some transactions may still be delivered.
-- (void)restoreCompletedTransactions  NS_AVAILABLE_IOS(3_0);
-- (void)restoreCompletedTransactionsWithApplicationUsername:(nullable NSString *)username NS_AVAILABLE_IOS(7_0);
+- (void)restoreCompletedTransactions  NS_AVAILABLE(10_7, 3_0);
+- (void)restoreCompletedTransactionsWithApplicationUsername:(nullable NSString *)username NS_AVAILABLE(10_9, 7_0);
 
 // Asynchronous.  Remove a finished (i.e. failed or completed) transaction from the queue.  Attempting to finish a purchasing transaction will throw an exception.
-- (void)finishTransaction:(SKPaymentTransaction *)transaction NS_AVAILABLE_IOS(3_0);
+- (void)finishTransaction:(SKPaymentTransaction *)transaction NS_AVAILABLE(10_7, 3_0);
 
 // Asynchronous.  Start the given downloads (SKDownload).
-- (void)startDownloads:(NSArray<SKDownload *> *)downloads NS_AVAILABLE_IOS(6_0);
+- (void)startDownloads:(NSArray<SKDownload *> *)downloads NS_AVAILABLE(10_8, 6_0);
 
 // Asynchronous.  Pause/resume downloads (SKDownload).
-- (void)pauseDownloads:(NSArray<SKDownload *> *)downloads NS_AVAILABLE_IOS(6_0);
-- (void)resumeDownloads:(NSArray<SKDownload *> *)downloads NS_AVAILABLE_IOS(6_0);
+- (void)pauseDownloads:(NSArray<SKDownload *> *)downloads NS_AVAILABLE(10_8, 6_0);
+- (void)resumeDownloads:(NSArray<SKDownload *> *)downloads NS_AVAILABLE(10_8, 6_0);
 
 // Asynchronous.  Cancel downloads (SKDownload)
-- (void)cancelDownloads:(NSArray<SKDownload *> *)downloads NS_AVAILABLE_IOS(6_0);
+- (void)cancelDownloads:(NSArray<SKDownload *> *)downloads NS_AVAILABLE(10_8, 6_0);
 
 // Observers are not retained.  The transactions array will only be synchronized with the server while the queue has observers.  This may require that the user authenticate.
-- (void)addTransactionObserver:(id <SKPaymentTransactionObserver>)observer NS_AVAILABLE_IOS(3_0);
-- (void)removeTransactionObserver:(id <SKPaymentTransactionObserver>)observer NS_AVAILABLE_IOS(3_0);
+- (void)addTransactionObserver:(id <SKPaymentTransactionObserver>)observer NS_AVAILABLE(10_7, 3_0);
+- (void)removeTransactionObserver:(id <SKPaymentTransactionObserver>)observer NS_AVAILABLE(10_7, 3_0);
 
 // Array of unfinished SKPaymentTransactions.  Only valid while the queue has observers.  Updated asynchronously.
-@property(nonatomic, readonly) NSArray<SKPaymentTransaction *> *transactions NS_AVAILABLE_IOS(3_0);
+@property(nonatomic, readonly) NSArray<SKPaymentTransaction *> *transactions NS_AVAILABLE(10_7, 3_0);
 
 @end
 
@@ -60,20 +60,20 @@
 @protocol SKPaymentTransactionObserver <NSObject>
 @required
 // Sent when the transaction array has changed (additions or state changes).  Client should check state of transactions and finish as appropriate.
-- (void)paymentQueue:(SKPaymentQueue *)queue updatedTransactions:(NSArray<SKPaymentTransaction *> *)transactions NS_AVAILABLE_IOS(3_0);
+- (void)paymentQueue:(SKPaymentQueue *)queue updatedTransactions:(NSArray<SKPaymentTransaction *> *)transactions NS_AVAILABLE(10_7, 3_0);
 
 @optional
 // Sent when transactions are removed from the queue (via finishTransaction:).
-- (void)paymentQueue:(SKPaymentQueue *)queue removedTransactions:(NSArray<SKPaymentTransaction *> *)transactions NS_AVAILABLE_IOS(3_0);
+- (void)paymentQueue:(SKPaymentQueue *)queue removedTransactions:(NSArray<SKPaymentTransaction *> *)transactions NS_AVAILABLE(10_7, 3_0);
 
 // Sent when an error is encountered while adding transactions from the user's purchase history back to the queue.
-- (void)paymentQueue:(SKPaymentQueue *)queue restoreCompletedTransactionsFailedWithError:(NSError *)error NS_AVAILABLE_IOS(3_0);
+- (void)paymentQueue:(SKPaymentQueue *)queue restoreCompletedTransactionsFailedWithError:(NSError *)error NS_AVAILABLE(10_7, 3_0);
 
 // Sent when all transactions from the user's purchase history have successfully been added back to the queue.
-- (void)paymentQueueRestoreCompletedTransactionsFinished:(SKPaymentQueue *)queue NS_AVAILABLE_IOS(3_0);
+- (void)paymentQueueRestoreCompletedTransactionsFinished:(SKPaymentQueue *)queue NS_AVAILABLE(10_7, 3_0);
 
 // Sent when the download state has changed.
-- (void)paymentQueue:(SKPaymentQueue *)queue updatedDownloads:(NSArray<SKDownload *> *)downloads NS_AVAILABLE_IOS(6_0);
+- (void)paymentQueue:(SKPaymentQueue *)queue updatedDownloads:(NSArray<SKDownload *> *)downloads NS_AVAILABLE(10_8, 6_0);
 
 // Sent when a user initiates an IAP buy from the App Store
 - (BOOL)paymentQueue:(SKPaymentQueue *)queue shouldAddStorePayment:(SKPayment *)payment forProduct:(SKProduct *)product NS_SWIFT_NAME(paymentQueue(_:shouldAddStorePayment:for:)) NS_AVAILABLE_IOS(11_0);
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKPaymentTransaction.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKPaymentTransaction.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKPaymentTransaction.h	2018-04-25 17:21:31.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKPaymentTransaction.h	2018-05-30 21:11:06.000000000 -0700
@@ -16,37 +16,37 @@
     SKPaymentTransactionStatePurchased,     // Transaction is in queue, user has been charged.  Client should complete the transaction.
     SKPaymentTransactionStateFailed,        // Transaction was cancelled or failed before being added to the server queue.
     SKPaymentTransactionStateRestored,      // Transaction was restored from user's purchase history.  Client should complete the transaction.
-    SKPaymentTransactionStateDeferred NS_ENUM_AVAILABLE_IOS(8_0),   // The transaction is in the queue, but its final status is pending external action.
-} NS_AVAILABLE_IOS(3_0);
+    SKPaymentTransactionStateDeferred NS_ENUM_AVAILABLE(10_10, 8_0),   // The transaction is in the queue, but its final status is pending external action.
+} NS_AVAILABLE(10_7, 3_0);
 
 NS_ASSUME_NONNULL_BEGIN
 
-SK_EXTERN_CLASS_AVAILABLE(3_0) @interface SKPaymentTransaction : NSObject {
+SK_EXTERN_CLASS_AVAILABLE(10_7, 3_0) @interface SKPaymentTransaction : NSObject {
 @private
     id _internal;
 }
 
 // Only set if state is SKPaymentTransactionFailed
-@property(nonatomic, readonly, nullable) NSError *error NS_AVAILABLE_IOS(3_0);
+@property(nonatomic, readonly, nullable) NSError *error NS_AVAILABLE(10_7, 3_0);
 
 // Only valid if state is SKPaymentTransactionStateRestored.
-@property(nonatomic, readonly, nullable) SKPaymentTransaction *originalTransaction NS_AVAILABLE_IOS(3_0);
+@property(nonatomic, readonly, nullable) SKPaymentTransaction *originalTransaction NS_AVAILABLE(10_7, 3_0);
 
-@property(nonatomic, readonly) SKPayment *payment NS_AVAILABLE_IOS(3_0);
+@property(nonatomic, readonly) SKPayment *payment NS_AVAILABLE(10_7, 3_0);
 
 // Available downloads (SKDownload) for this transaction
-@property(nonatomic, readonly) NSArray<SKDownload *> *downloads NS_AVAILABLE_IOS(6_0);
+@property(nonatomic, readonly) NSArray<SKDownload *> *downloads NS_AVAILABLE(10_8, 6_0);
 
 // The date when the transaction was added to the server queue.  Only valid if state is SKPaymentTransactionStatePurchased or SKPaymentTransactionStateRestored.
-@property(nonatomic, readonly, nullable) NSDate *transactionDate NS_AVAILABLE_IOS(3_0);
+@property(nonatomic, readonly, nullable) NSDate *transactionDate NS_AVAILABLE(10_7, 3_0);
 
 // The unique server-provided identifier.  Only valid if state is SKPaymentTransactionStatePurchased or SKPaymentTransactionStateRestored.
-@property(nonatomic, readonly, nullable) NSString *transactionIdentifier NS_AVAILABLE_IOS(3_0);
+@property(nonatomic, readonly, nullable) NSString *transactionIdentifier NS_AVAILABLE(10_7, 3_0);
 
 // Only valid if state is SKPaymentTransactionStatePurchased.
 @property(nonatomic, readonly, nullable) NSData *transactionReceipt NS_DEPRECATED_IOS(3_0, 7_0, "Use -[NSBundle appStoreReceiptURL]");
 
-@property(nonatomic, readonly) SKPaymentTransactionState transactionState NS_AVAILABLE_IOS(3_0);
+@property(nonatomic, readonly) SKPaymentTransactionState transactionState NS_AVAILABLE(10_7, 3_0);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProduct.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProduct.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProduct.h	2018-04-25 17:21:31.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProduct.h	2018-05-30 21:11:06.000000000 -0700
@@ -15,11 +15,14 @@
     SKProductPeriodUnitWeek,
     SKProductPeriodUnitMonth,
     SKProductPeriodUnitYear
-} NS_SWIFT_NAME(SKProduct.PeriodUnit);
+} NS_SWIFT_NAME(SKProduct.PeriodUnit) NS_AVAILABLE(10_13_2, 11_2);
 
 NS_ASSUME_NONNULL_BEGIN
 
-SK_EXTERN_CLASS_AVAILABLE(11_2) @interface SKProductSubscriptionPeriod : NSObject
+SK_EXTERN_CLASS_AVAILABLE(10_13_2, 11_2) @interface SKProductSubscriptionPeriod : NSObject {
+@private
+    id _internal;
+}
 
 @property(nonatomic, readonly) NSUInteger numberOfUnits;
 
@@ -27,33 +30,37 @@
 
 @end
 
-SK_EXTERN_CLASS_AVAILABLE(3_0) @interface SKProduct : NSObject {
+SK_EXTERN_CLASS_AVAILABLE(10_7, 3_0) @interface SKProduct : NSObject {
 @private
     id _internal;
 }
 
-@property(nonatomic, readonly) NSString *localizedDescription NS_AVAILABLE_IOS(3_0);
+@property(nonatomic, readonly) NSString *localizedDescription NS_AVAILABLE(10_7, 3_0);
 
-@property(nonatomic, readonly) NSString *localizedTitle NS_AVAILABLE_IOS(3_0);
+@property(nonatomic, readonly) NSString *localizedTitle NS_AVAILABLE(10_7, 3_0);
 
-@property(nonatomic, readonly) NSDecimalNumber *price NS_AVAILABLE_IOS(3_0);
+@property(nonatomic, readonly) NSDecimalNumber *price NS_AVAILABLE(10_7, 3_0);
 
-@property(nonatomic, readonly) NSLocale *priceLocale NS_AVAILABLE_IOS(3_0);
+@property(nonatomic, readonly) NSLocale *priceLocale NS_AVAILABLE(10_7, 3_0);
 
-@property(nonatomic, readonly) NSString *productIdentifier NS_AVAILABLE_IOS(3_0);
+@property(nonatomic, readonly) NSString *productIdentifier NS_AVAILABLE(10_7, 3_0);
 
 // YES if this product has content downloadable using SKDownload
-@property(nonatomic, readonly, getter=isDownloadable) BOOL downloadable NS_AVAILABLE_IOS(6_0);
+@property(nonatomic, readonly, getter=isDownloadable) BOOL downloadable NS_AVAILABLE(10_8, 6_0);
 
 // Sizes in bytes (NSNumber [long long]) of the downloads available for this product
-@property(nonatomic, readonly) NSArray<NSNumber *> *downloadContentLengths NS_AVAILABLE_IOS(6_0);
+@property(nonatomic, readonly) NSArray<NSNumber *> *contentLengths NS_DEPRECATED_MAC(10_8, 10_14, "Use [SKProduct downloadContentLengths] instead");
+@property(nonatomic, readonly) NSArray<NSNumber *> *downloadContentLengths NS_AVAILABLE(10_14, 6_0);
 
 // Version of the downloadable content
-@property(nonatomic, readonly) NSString *downloadContentVersion NS_AVAILABLE_IOS(6_0);
+@property(nonatomic, readonly) NSString *contentVersion NS_DEPRECATED_MAC(10_8, 10_14, "Use [SKProduct downloadContentVersion] instead");
+@property(nonatomic, readonly) NSString *downloadContentVersion NS_AVAILABLE(10_14, 6_0);
+
+@property(nonatomic, readonly, nullable) SKProductSubscriptionPeriod *subscriptionPeriod NS_AVAILABLE(10_13_2, 11_2);
 
-@property(nonatomic, readonly, nullable) SKProductSubscriptionPeriod *subscriptionPeriod NS_AVAILABLE_IOS(11_2);
+@property(nonatomic, readonly, nullable) SKProductDiscount *introductoryPrice NS_AVAILABLE(10_13_2, 11_2);
 
-@property(nonatomic, readonly, nullable) SKProductDiscount *introductoryPrice NS_AVAILABLE_IOS(11_2);
+@property(nonatomic, readonly, nullable) NSString *subscriptionGroupIdentifier NS_AVAILABLE(10_14, 12_0);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductDiscount.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductDiscount.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductDiscount.h	2018-04-25 17:21:31.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductDiscount.h	2018-05-30 21:11:06.000000000 -0700
@@ -14,21 +14,24 @@
     SKProductDiscountPaymentModePayAsYouGo,
     SKProductDiscountPaymentModePayUpFront,
     SKProductDiscountPaymentModeFreeTrial
-} NS_SWIFT_NAME(SKProductDiscount.PaymentMode);
+} NS_SWIFT_NAME(SKProductDiscount.PaymentMode) NS_AVAILABLE(10_13_2, 11_2);
 
 NS_ASSUME_NONNULL_BEGIN
 
-SK_EXTERN_CLASS_AVAILABLE(11_2) @interface SKProductDiscount : NSObject
+SK_EXTERN_CLASS_AVAILABLE(10_13_2, 11_2) @interface SKProductDiscount : NSObject {
+@private
+    id _internal;
+}
 
-@property(nonatomic, readonly) NSDecimalNumber *price NS_AVAILABLE_IOS(11_2);
+@property(nonatomic, readonly) NSDecimalNumber *price NS_AVAILABLE(10_13_2, 11_2);
 
-@property(nonatomic, readonly) NSLocale *priceLocale NS_AVAILABLE_IOS(11_2);
+@property(nonatomic, readonly) NSLocale *priceLocale NS_AVAILABLE(10_13_2, 11_2);
 
-@property(nonatomic, readonly) SKProductSubscriptionPeriod *subscriptionPeriod NS_AVAILABLE_IOS(11_2);
+@property(nonatomic, readonly) SKProductSubscriptionPeriod *subscriptionPeriod NS_AVAILABLE(10_13_2, 11_2);
 
-@property(nonatomic, readonly) NSUInteger numberOfPeriods NS_AVAILABLE_IOS(11_2);
+@property(nonatomic, readonly) NSUInteger numberOfPeriods NS_AVAILABLE(10_13_2, 11_2);
 
-@property(nonatomic, readonly) SKProductDiscountPaymentMode paymentMode NS_AVAILABLE_IOS(11_2);
+@property(nonatomic, readonly) SKProductDiscountPaymentMode paymentMode NS_AVAILABLE(10_13_2, 11_2);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductStorePromotionController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductStorePromotionController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductStorePromotionController.h	2018-04-25 17:21:31.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductStorePromotionController.h	2018-05-30 21:11:06.000000000 -0700
@@ -18,7 +18,7 @@
     SKProductStorePromotionVisibilityHide,
 } NS_ENUM_AVAILABLE_IOS(11_0);
 
-SK_EXTERN_CLASS_AVAILABLE(11_0) @interface SKProductStorePromotionController : NSObject
+SK_EXTERN_CLASS_AVAILABLE_IOS(11_0) @interface SKProductStorePromotionController : NSObject
 
 + (instancetype)defaultController NS_AVAILABLE_IOS(11_0);
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductsRequest.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductsRequest.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductsRequest.h	2018-04-25 17:21:31.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductsRequest.h	2018-05-30 21:11:06.000000000 -0700
@@ -15,35 +15,35 @@
 
 @required
 // Sent immediately before -requestDidFinish:
-- (void)productsRequest:(SKProductsRequest *)request didReceiveResponse:(SKProductsResponse *)response NS_AVAILABLE_IOS(3_0);
+- (void)productsRequest:(SKProductsRequest *)request didReceiveResponse:(SKProductsResponse *)response NS_AVAILABLE(10_7, 3_0);
 
 @end
 
 
 // request information about products for your application
-SK_EXTERN_CLASS_AVAILABLE(3_0) @interface SKProductsRequest : SKRequest {
+SK_EXTERN_CLASS_AVAILABLE(10_7, 3_0) @interface SKProductsRequest : SKRequest {
 @private
     id _productsRequestInternal;
 }
 
 // Set of string product identifiers
-- (instancetype)initWithProductIdentifiers:(NSSet<NSString *> *)productIdentifiers NS_AVAILABLE_IOS(3_0);
+- (instancetype)initWithProductIdentifiers:(NSSet<NSString *> *)productIdentifiers NS_AVAILABLE(10_7, 3_0);
 
-@property(nonatomic, assign, nullable) id <SKProductsRequestDelegate> delegate NS_AVAILABLE_IOS(3_0);
+@property(nonatomic, assign, nullable) id <SKProductsRequestDelegate> delegate NS_AVAILABLE(10_7, 3_0);
 
 @end
 
 
-SK_EXTERN_CLASS_AVAILABLE(3_0) @interface SKProductsResponse : NSObject {
+SK_EXTERN_CLASS_AVAILABLE(10_7, 3_0) @interface SKProductsResponse : NSObject {
 @private
     id _internal;
 }
 
 // Array of SKProduct instances.
-@property(nonatomic, readonly) NSArray<SKProduct *> *products NS_AVAILABLE_IOS(3_0);
+@property(nonatomic, readonly) NSArray<SKProduct *> *products NS_AVAILABLE(10_7, 3_0);
 
 // Array of invalid product identifiers.
-@property(nonatomic, readonly) NSArray<NSString *> *invalidProductIdentifiers NS_AVAILABLE_IOS(3_0);
+@property(nonatomic, readonly) NSArray<NSString *> *invalidProductIdentifiers NS_AVAILABLE(10_7, 3_0);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKReceiptRefreshRequest.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKReceiptRefreshRequest.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKReceiptRefreshRequest.h	2018-04-25 17:21:31.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKReceiptRefreshRequest.h	2018-05-30 21:11:06.000000000 -0700
@@ -11,18 +11,21 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-SK_EXTERN_CLASS_AVAILABLE(7_0) @interface SKReceiptRefreshRequest : SKRequest
+SK_EXTERN_CLASS_AVAILABLE(10_9, 7_0) @interface SKReceiptRefreshRequest : SKRequest {
+@private
+    NSDictionary *_properties;
+}
 
-- (instancetype)initWithReceiptProperties:(nullable NSDictionary<NSString *, id> *)properties NS_AVAILABLE_IOS(7_0);
-@property (nonatomic, readonly, nullable) NSDictionary<NSString *, id> *receiptProperties NS_AVAILABLE_IOS(7_0);
+- (instancetype)initWithReceiptProperties:(nullable NSDictionary<NSString *, id> *)properties NS_AVAILABLE(10_9, 7_0);
+@property (nonatomic, readonly, nullable) NSDictionary<NSString *, id> *receiptProperties NS_AVAILABLE(10_9, 7_0);
 
 @end
 
-SK_EXTERN void SKTerminateForInvalidReceipt(void) NS_AVAILABLE_IOS(7_1);
+SK_EXTERN void SKTerminateForInvalidReceipt(void) NS_AVAILABLE(10_14, 7_1);
 
 // Receipt properties for sandbox testing:
-SK_EXTERN NSString * const SKReceiptPropertyIsExpired NS_AVAILABLE_IOS(7_0);  // NSNumber BOOL, defaults to NO
-SK_EXTERN NSString * const SKReceiptPropertyIsRevoked NS_AVAILABLE_IOS(7_0);  // NSNumber BOOL, defaults to NO
-SK_EXTERN NSString * const SKReceiptPropertyIsVolumePurchase NS_AVAILABLE_IOS(7_0);  // NSNumber BOOL, defaults to NO
+SK_EXTERN NSString * const SKReceiptPropertyIsExpired NS_AVAILABLE(10_9, 7_0);  // NSNumber BOOL, defaults to NO
+SK_EXTERN NSString * const SKReceiptPropertyIsRevoked NS_AVAILABLE(10_9, 7_0);  // NSNumber BOOL, defaults to NO
+SK_EXTERN NSString * const SKReceiptPropertyIsVolumePurchase NS_AVAILABLE(10_9, 7_0);  // NSNumber BOOL, defaults to NO
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKRequest.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKRequest.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKRequest.h	2018-04-25 17:21:31.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKRequest.h	2018-05-30 21:11:06.000000000 -0700
@@ -13,18 +13,18 @@
 @protocol SKRequestDelegate;
 
 // Base class used to fetch data from the store.  Should not be used directly.
-SK_EXTERN_CLASS_AVAILABLE(3_0) @interface SKRequest : NSObject {
+SK_EXTERN_CLASS_AVAILABLE(10_7, 3_0) @interface SKRequest : NSObject {
 @private
     id _requestInternal;
 }
 
-@property(nonatomic, assign, nullable) id <SKRequestDelegate> delegate NS_AVAILABLE_IOS(3_0);
+@property(nonatomic, assign, nullable) id <SKRequestDelegate> delegate NS_AVAILABLE(10_7, 3_0);
 
 // Cancel the request if it has started.
-- (void)cancel NS_AVAILABLE_IOS(3_0);
+- (void)cancel NS_AVAILABLE(10_7, 3_0);
 
 // Start the request if it has not already been started.
-- (void)start NS_AVAILABLE_IOS(3_0);
+- (void)start NS_AVAILABLE(10_7, 3_0);
 
 @end
 
@@ -32,8 +32,8 @@
 @protocol SKRequestDelegate <NSObject>
 
 @optional
-- (void)requestDidFinish:(SKRequest *)request NS_AVAILABLE_IOS(3_0);
-- (void)request:(SKRequest *)request didFailWithError:(NSError *)error NS_AVAILABLE_IOS(3_0);
+- (void)requestDidFinish:(SKRequest *)request NS_AVAILABLE(10_7, 3_0);
+- (void)request:(SKRequest *)request didFailWithError:(NSError *)error NS_AVAILABLE(10_7, 3_0);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKStoreProductViewController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKStoreProductViewController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKStoreProductViewController.h	2018-04-25 17:21:31.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKStoreProductViewController.h	2018-05-30 21:11:06.000000000 -0700
@@ -13,10 +13,10 @@
 @protocol SKStoreProductViewControllerDelegate;
 
 /* View controller to display iTunes Store product information */
-SK_EXTERN_CLASS_AVAILABLE(6_0) __TVOS_PROHIBITED @interface SKStoreProductViewController : UIViewController
+SK_EXTERN_CLASS_AVAILABLE_IOS(6_0) __TVOS_PROHIBITED @interface SKStoreProductViewController : UIViewController
 
 // Delegate for product page events
-@property(nonatomic, assign, nullable) id <SKStoreProductViewControllerDelegate> delegate NS_AVAILABLE_IOS(6_0);
+@property(nonatomic, weak, nullable) id <SKStoreProductViewControllerDelegate> delegate NS_AVAILABLE_IOS(6_0);
 
 // Load product view for the product with the given parameters.  See below for parameters (SKStoreProductParameter*).
 // Block is invoked when the load finishes.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKStoreReviewController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKStoreReviewController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKStoreReviewController.h	2018-04-25 17:21:31.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKStoreReviewController.h	2018-05-30 21:11:06.000000000 -0700
@@ -5,13 +5,13 @@
 //  Copyright © 2016 Apple Inc. All rights reserved.
 //
 
+#import <Foundation/Foundation.h>
 #import <StoreKit/StoreKitDefines.h>
-#import <UIKit/UIKit.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
 /** Controller class to request a review from the current user */
-SK_EXTERN_CLASS_AVAILABLE(10_3) __TVOS_UNAVAILABLE @interface SKStoreReviewController : NSObject
+SK_EXTERN_CLASS_AVAILABLE(10_14, 10_3) __TVOS_UNAVAILABLE @interface SKStoreReviewController : NSObject
 
 /** Request StoreKit to ask the user for an app review. This may or may not show any UI.
  *
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKit.apinotes /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKit.apinotes
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKit.apinotes	2018-04-25 17:21:31.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKit.apinotes	2018-05-16 16:57:36.000000000 -0700
@@ -16,3 +16,10 @@
     SwiftName: "affiliateTokenKey"
   - Name: "SKCloudServiceSetupOptionsCampaignTokenKey"
     SwiftName: "campaignTokenKey"
+- Version: 4
+  Classes:
+  - Name: SKMutablePayment
+    Properties:
+    - Name: 'applicationUsername'
+      PropertyKind: Instance
+      Nullability: N
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKitDefines.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKitDefines.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKitDefines.h	2018-04-25 17:21:31.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKitDefines.h	2018-05-30 21:11:06.000000000 -0700
@@ -12,4 +12,6 @@
 #endif
 
 #define	SK_EXTERN_CLASS	__attribute__((visibility("default")))
-#define SK_EXTERN_CLASS_AVAILABLE(version) __attribute__((visibility("default"))) NS_CLASS_AVAILABLE(NA, version)
+#define SK_EXTERN_CLASS_AVAILABLE(_mac, _ios) __attribute__((visibility("default"))) NS_CLASS_AVAILABLE(_mac, _ios)
+#define SK_EXTERN_CLASS_AVAILABLE_MAC(version) __attribute__((visibility("default"))) NS_CLASS_AVAILABLE_MAC(version)
+#define SK_EXTERN_CLASS_AVAILABLE_IOS(version) __attribute__((visibility("default"))) NS_CLASS_AVAILABLE_IOS(version)

```