#CloudKit.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKAcceptSharesOperation.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKAcceptSharesOperation.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKAcceptSharesOperation.h	2020-07-30 18:54:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKAcceptSharesOperation.h	2020-08-13 07:35:30.000000000 -0400
@@ -20,14 +20,19 @@
 
 @property (nonatomic, copy, nullable) NSArray<CKShareMetadata *> *shareMetadatas;
 
-/*! Called once for each share metadata that the server processed. If error is nil then the share was successfully accepted. */
+/*! @abstract Called once for each share metadata that the server processed
+ *
+ *  @discussion If error is nil then the share was successfully accepted.
+ *  Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
+ */
 @property (nonatomic, copy, nullable) void (^perShareCompletionBlock)(CKShareMetadata *shareMetadata, CKShare * _Nullable acceptedShare, NSError * _Nullable error);
 
 /*! @abstract This block is called when the operation completes.
  *
- *  @discussion The [NSOperation completionBlock] will also be called if both are set.
- *  If the error is `CKErrorPartialFailure`, the error's userInfo dictionary contains a dictionary of shareURLs to errors keyed off of `CKPartialErrorsByItemIDKey`.
+ *  @discussion The @code -[NSOperation completionBlock] @endcode will also be called if both are set.
+ *  If the error is @c CKErrorPartialFailure, the error's userInfo dictionary contains a dictionary of shareURLs to errors keyed off of @c CKPartialErrorsByItemIDKey.
  *  This call happens as soon as the server has seen all record changes, and may be invoked while the server is processing the side effects of those changes.
+ *  Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
  */
 @property (nonatomic, copy, nullable) void (^acceptSharesCompletionBlock)(NSError * _Nullable operationError);
 @end
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKContainer.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKContainer.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKContainer.h	2020-07-30 08:15:23.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKContainer.h	2020-08-13 07:37:16.000000000 -0400
@@ -37,15 +37,15 @@
 /*! @abstract Convenience method that uses the calling process' "iCloud.\(application-identifier)" as the container identifier
  *
  *  @discussion
- *  application-identifier is the calling process' `application-identifier` entitlement on iOS / tvOS / watchOS.
- *  application-identifier is the calling process' `com.apple.application-identifier` entitlement on macOS.
- *  On all OSes, if an `com.apple.developer.associated-application-identifier` entitlement is present, its value will be preferred over the `application-identifier` variants.
+ *  application-identifier is the calling process' @c application-identifier entitlement on iOS / tvOS / watchOS.
+ *  application-identifier is the calling process' @c com.apple.application-identifier entitlement on macOS.
+ *  On all OSes, if an @c com.apple.developer.associated-application-identifier entitlement is present, its value will be preferred over the @c application-identifier variants.
  */
 + (CKContainer *)defaultContainer;
 
 /*! @abstract Obtain a CKContainer for the given containerIdentifier
  *
- *  @discussion If the application is in production mode (aka, `com.apple.developer.icloud-container-environment` is set to Production in your entitlements plist, and you have no override in `com.apple.developer.icloud-container-development-container-identifiers`), then the production environment is used.
+ *  @discussion If the application is in production mode (aka, @c com.apple.developer.icloud-container-environment is set to Production in your entitlements plist, and you have no override in @c com.apple.developer.icloud-container-development-container-identifiers), then the production environment is used.
  */
 + (CKContainer *)containerWithIdentifier:(NSString *)containerIdentifier;
 
@@ -100,7 +100,7 @@
 
 /*! @abstract This local notification is posted when there has been any change to the logged in iCloud account.
  *
- *  @discussion On receipt, an updated account status should be obtained by calling `accountStatusWithCompletionHandler:`
+ *  @discussion On receipt, an updated account status should be obtained by calling @c accountStatusWithCompletionHandler:
  */
 CK_EXTERN NSString * const CKAccountChangedNotification API_AVAILABLE(macos(10.11), ios(9.0), watchos(3.0));
 
@@ -139,15 +139,15 @@
 
 @interface CKContainer (UserRecords)
 
-/*! @discussion If there is no iCloud account configured, or if access is restricted, a `CKErrorNotAuthenticated` error will be returned.
+/*! @discussion If there is no iCloud account configured, or if access is restricted, a @c CKErrorNotAuthenticated error will be returned.
  *
- *  This work is treated as having `NSQualityOfServiceUserInitiated` quality of service.
+ *  This work is treated as having @c NSQualityOfServiceUserInitiated quality of service.
  */
 - (void)fetchUserRecordIDWithCompletionHandler:(void (^)(CKRecordID * _Nullable recordID, NSError * _Nullable error))completionHandler;
 
 /*! @abstract Fetches all user records that match an entry in the user's address book.
  *
- *  @discussion `CKDiscoverUserIdentityOperation` is the more configurable, CKOperation-based alternatives to these methods
+ *  @discussion @c CKDiscoverUserIdentityOperation is the more configurable, @c CKOperation -based alternatives to these methods
  */
 - (void)discoverAllIdentitiesWithCompletionHandler:(void (^)(NSArray<CKUserIdentity *> * _Nullable userIdentities, NSError * _Nullable error))completionHandler API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0)) API_UNAVAILABLE(tvos);
 - (void)discoverUserIdentityWithEmailAddress:(NSString *)email completionHandler:(void (^)(CKUserIdentity * _Nullable userInfo, NSError * _Nullable error))completionHandler API_AVAILABLE(macos(10.12), ios(10.0), tvos(10.0), watchos(3.0));
@@ -160,7 +160,7 @@
 
 /*! @abstract Fetches share participants matching the provided info.
  *
- *  @discussion `CKFetchShareParticipantsOperation` is the more configurable, `CKOperation`-based alternative to these methods.
+ *  @discussion @c CKFetchShareParticipantsOperation is the more configurable, @c CKOperation -based alternative to these methods.
  */
 - (void)fetchShareParticipantWithEmailAddress:(NSString *)emailAddress completionHandler:(void (^)(CKShareParticipant * _Nullable shareParticipant, NSError * _Nullable error))completionHandler API_AVAILABLE(macos(10.12), ios(10.0), tvos(10.0), watchos(3.0));
 - (void)fetchShareParticipantWithPhoneNumber:(NSString *)phoneNumber completionHandler:(void (^)(CKShareParticipant * _Nullable shareParticipant, NSError *_Nullable error))completionHandler API_AVAILABLE(macos(10.12), ios(10.0), tvos(10.0), watchos(3.0));
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKDatabase.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKDatabase.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKDatabase.h	2020-07-30 18:55:31.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKDatabase.h	2020-08-13 13:11:42.000000000 -0400
@@ -29,34 +29,34 @@
 /*! @abstract Convenience APIs
  *
  *  @discussion These calls operate on a single item in the default zone and allow for simple operations.
- *  If you'd like to batch your requests, add dependencies between requests, set priorities, or schedule operations on your own queue, take a look at the corresponding `CKOperation`.
- *  This work is treated as having `NSQualityOfServiceUserInitiated` quality of service.
+ *  If you'd like to batch your requests, add dependencies between requests, set priorities, or schedule operations on your own queue, take a look at the corresponding @c CKOperation.
+ *  This work is treated as having @c NSQualityOfServiceUserInitiated quality of service.
  */
 @interface CKDatabase (ConvenienceMethods)
 
 #pragma mark Record Convenience Methods
-/*! `CKFetchRecordsOperation` and `CKModifyRecordsOperation` are the more configurable, `CKOperation`-based alternatives to these methods */
+/*! @c CKFetchRecordsOperation and @c CKModifyRecordsOperation are the more configurable, @c CKOperation -based alternatives to these methods */
 - (void)fetchRecordWithID:(CKRecordID *)recordID completionHandler:(void (^)(CKRecord * _Nullable record, NSError * _Nullable error))completionHandler;
 - (void)saveRecord:(CKRecord *)record completionHandler:(void (^)(CKRecord * _Nullable record, NSError * _Nullable error))completionHandler;
 - (void)deleteRecordWithID:(CKRecordID *)recordID completionHandler:(void (^)(CKRecordID * _Nullable recordID, NSError * _Nullable error))completionHandler;
 
 #pragma mark Query Convenience Method
-/*! @discussion `CKQueryOperation` is the more configurable, `CKOperation`-based alternative to this method
- *  Queries can potentially return a large number of records, and the server will return those records in batches. This convenience API will only fetch the first batch of results (equivalent to using `CKQueryOperationMaximumResults`).
- *  If you would like to fetch all results, use `CKQueryOperation` and its `CKQueryCursor` instead.
- *  Queries invoked within a `sharedCloudDatabase` must specify a `zoneID`.  Cross-zone queries are not supported in a `sharedCloudDatabase`
+/*! @discussion @c CKQueryOperation is the more configurable, @c CKOperation -based alternative to this method
+ *  Queries can potentially return a large number of records, and the server will return those records in batches. This convenience API will only fetch the first batch of results (equivalent to using @c CKQueryOperationMaximumResults).
+ *  If you would like to fetch all results, use @c CKQueryOperation and its @c CKQueryCursor instead.
+ *  Queries invoked within a @c sharedCloudDatabase must specify a @c zoneID.  Cross-zone queries are not supported in a @c sharedCloudDatabase
  */
 - (void)performQuery:(CKQuery *)query inZoneWithID:(nullable CKRecordZoneID *)zoneID completionHandler:(void (^)(NSArray<CKRecord *> * _Nullable results, NSError * _Nullable error))completionHandler;
 
 #pragma mark Record Zone Convenience Methods
-/*! `CKFetchRecordZonesOperation` and `CKModifyRecordZonesOperation` are the more configurable, `CKOperation`-based alternatives to these methods */
+/*! @c CKFetchRecordZonesOperation and @c CKModifyRecordZonesOperation are the more configurable, @c CKOperation -based alternatives to these methods */
 - (void)fetchAllRecordZonesWithCompletionHandler:(void (^)(NSArray<CKRecordZone *> * _Nullable zones, NSError * _Nullable error))completionHandler;
 - (void)fetchRecordZoneWithID:(CKRecordZoneID *)zoneID completionHandler:(void (^)(CKRecordZone * _Nullable zone, NSError * _Nullable error))completionHandler;
 - (void)saveRecordZone:(CKRecordZone *)zone completionHandler:(void (^)(CKRecordZone * _Nullable zone, NSError * _Nullable error))completionHandler;
 - (void)deleteRecordZoneWithID:(CKRecordZoneID *)zoneID completionHandler:(void (^)(CKRecordZoneID * _Nullable zoneID, NSError * _Nullable error))completionHandler;
 
 #pragma mark Subscription Convenience Methods
-/*! `CKFetchSubscriptionsOperation` and `CKModifySubscriptionsOperation` are the more configurable, `CKOperation`-based alternative to these methods */
+/*! @c CKFetchSubscriptionsOperation and @c CKModifySubscriptionsOperation are the more configurable, @c CKOperation -based alternative to these methods */
 - (void)fetchSubscriptionWithID:(CKSubscriptionID)subscriptionID completionHandler:(void (^)(CKSubscription * _Nullable subscription, NSError * _Nullable error))completionHandler API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 - (void)fetchAllSubscriptionsWithCompletionHandler:(void (^)(NSArray<CKSubscription *> * _Nullable subscriptions, NSError * _Nullable error))completionHandler API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 - (void)saveSubscription:(CKSubscription *)subscription completionHandler:(void (^)(CKSubscription * _Nullable subscription, NSError * _Nullable error))completionHandler API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKDatabaseOperation.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKDatabaseOperation.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKDatabaseOperation.h	2020-07-30 18:54:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKDatabaseOperation.h	2020-08-13 07:35:29.000000000 -0400
@@ -16,7 +16,7 @@
 
 /*! @abstract The database on which to perform the operation.
  *
- * @discussion If no database is set, `[self.container privateCloudDatabase]` is used.
+ * @discussion If no database is set, @code [self.container privateCloudDatabase] @endcode is used.
  * This will also set the container property of the operation's configuration to match the container of the passed-in database.
  */
 @property (nonatomic, strong, nullable) CKDatabase *database;
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKDiscoverAllUserIdentitiesOperation.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKDiscoverAllUserIdentitiesOperation.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKDiscoverAllUserIdentitiesOperation.h	2020-07-30 18:54:01.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKDiscoverAllUserIdentitiesOperation.h	2020-08-13 07:35:30.000000000 -0400
@@ -24,7 +24,17 @@
 
 - (instancetype)init NS_DESIGNATED_INITIALIZER;
 
+/*! @abstract Called once for each successfully-discovered user identity from the device's address book.
+ *
+ *  @discussion Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
+ */
 @property (nonatomic, copy, nullable) void (^userIdentityDiscoveredBlock)(CKUserIdentity *identity);
+
+/*! @abstract This block is called when the operation completes.
+ *
+ *  @discussion The @code -[NSOperation completionBlock] @endcode will also be called if both are set.
+ *  Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
+ */
 @property (nonatomic, copy, nullable) void (^discoverAllUserIdentitiesCompletionBlock)(NSError * _Nullable operationError);
 
 @end
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKDiscoverUserIdentitiesOperation.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKDiscoverUserIdentitiesOperation.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKDiscoverUserIdentitiesOperation.h	2020-07-30 18:54:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKDiscoverUserIdentitiesOperation.h	2020-08-13 07:35:30.000000000 -0400
@@ -20,11 +20,16 @@
 
 @property (nonatomic, copy) NSArray<CKUserIdentityLookupInfo *> *userIdentityLookupInfos;
 
+/*! @abstract Called once for each user identity lookup info that was successfully discovered on the server
+ *
+ *  @discussion Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
+ */
 @property (nonatomic, copy, nullable) void (^userIdentityDiscoveredBlock)(CKUserIdentity *identity, CKUserIdentityLookupInfo * lookupInfo);
 
 /*! @abstract This block is called when the operation completes.
  *
- *  @discussion The [NSOperation completionBlock] will also be called if both are set.
+ *  @discussion The @code -[NSOperation completionBlock] @endcode will also be called if both are set.
+ *  Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
  */
 @property (nonatomic, copy, nullable) void (^discoverUserIdentitiesCompletionBlock)(NSError * _Nullable operationError);
 
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKError.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKError.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKError.h	2020-07-31 13:12:38.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKError.h	2020-08-13 13:09:41.000000000 -0400
@@ -18,17 +18,18 @@
  */
 CK_EXTERN NSString * const CKPartialErrorsByItemIDKey API_AVAILABLE(macos(10.10), ios(8.0), watchos(3.0));
 
-/*! If the server rejects a record save because it has been modified since the last time it was read, a `CKErrorServerRecordChanged` error will be returned and it will contain versions of the record in its userInfo dictionary. Apply your custom conflict resolution logic to the server record under `CKServerRecordKey` and attempt a save of that record. */
+/*! If the server rejects a record save because it has been modified since the last time it was read, a @c CKErrorServerRecordChanged error will be returned and it will contain versions of the record in its userInfo dictionary. Apply your custom conflict resolution logic to the server record under @c CKServerRecordKey and attempt a save of that record. */
 CK_EXTERN NSString * const CKRecordChangedErrorAncestorRecordKey API_AVAILABLE(macos(10.10), ios(8.0), watchos(3.0));
 CK_EXTERN NSString * const CKRecordChangedErrorServerRecordKey API_AVAILABLE(macos(10.10), ios(8.0), watchos(3.0));
 CK_EXTERN NSString * const CKRecordChangedErrorClientRecordKey API_AVAILABLE(macos(10.10), ios(8.0), watchos(3.0));
 
-/*! On some errors, the userInfo dictionary may contain a NSNumber instance that specifies the period of time in seconds after which the client may retry the request. For example, this key will be on `CKErrorServiceUnavailable`, `CKErrorRequestRateLimited`, and other errors for which the recommended resolution is to retry after a delay.
+/*! On some errors, the userInfo dictionary may contain a NSNumber instance that specifies the period of time in seconds after which the client may retry the request. For example, this key will be on @c CKErrorServiceUnavailable, @c CKErrorRequestRateLimited, and other errors for which the recommended resolution is to retry after a delay.
  */
 CK_EXTERN NSString * const CKErrorRetryAfterKey API_AVAILABLE(macos(10.10), ios(8.0), watchos(3.0));
 
 typedef NS_ENUM(NSInteger, CKErrorCode) {
-    /*! CloudKit.framework encountered an error.  This is a non-recoverable error. */    CKErrorInternalError                  = 1,
+    /*! CloudKit.framework encountered an error.  This is a non-recoverable error. */
+    CKErrorInternalError                  = 1,
     
     /*! Some items failed, but the operation succeeded overall. Check CKPartialErrorsByItemIDKey in the userInfo dictionary for more details. */
     CKErrorPartialFailure                 = 2,
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchDatabaseChangesOperation.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchDatabaseChangesOperation.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchDatabaseChangesOperation.h	2020-07-30 18:54:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchDatabaseChangesOperation.h	2020-08-13 07:54:46.000000000 -0400
@@ -15,11 +15,11 @@
  *
  *  @abstract This operation will fetch changes to record zones within a database
  *
- *  @discussion If a change anchor from a previous `CKFetchDatabaseChangesOperation` is passed in, only the zones that have changed since that anchor will be returned.
- *  This per-database `serverChangeToken` is not to be confused with the per-recordZone `serverChangeToken` from `CKFetchRecordZoneChangesOperation`.
+ *  @discussion If a change anchor from a previous @c CKFetchDatabaseChangesOperation is passed in, only the zones that have changed since that anchor will be returned.
+ *  This per-database @c serverChangeToken is not to be confused with the per-recordZone @c serverChangeToken from @c CKFetchRecordZoneChangesOperation.
  *  If this is your first fetch or if you wish to re-fetch all zones, pass nil for the change token.
  *  Change token are opaque tokens and clients should not infer any behavior based on their content.
- *  `CKFetchDatabaseChangesOperation` is supported in a `privateCloudDatabase` and `sharedCloudDatabase`
+ *  @c CKFetchDatabaseChangesOperation is supported in a @c privateCloudDatabase and @c sharedCloudDatabase
  */
 API_AVAILABLE(macos(10.12), ios(10.0), tvos(10.0), watchos(3.0))
 @interface CKFetchDatabaseChangesOperation : CKDatabaseOperation
@@ -32,28 +32,32 @@
 
 /*! @discussion When set to YES, this operation will send repeated requests to the server until all record zone changes have been fetched.
  *
- *  `changeTokenUpdatedBlock` will be invoked periodically, to give clients an updated change token so that already-fetched record zone changes don't need to be re-fetched on a subsequent operation.
- *  When set to NO, it is the responsibility of the caller to issue subsequent fetch-changes operations when moreComing is YES in a `fetchDatabaseChangesCompletionBlock` invocation.
- *  `fetchAllChanges` is YES by default
+ *  @c changeTokenUpdatedBlock will be invoked periodically, to give clients an updated change token so that already-fetched record zone changes don't need to be re-fetched on a subsequent operation.
+ *  When set to NO, it is the responsibility of the caller to issue subsequent fetch-changes operations when moreComing is YES in a @c fetchDatabaseChangesCompletionBlock invocation.
+ *  @c fetchAllChanges is @c YES by default
+ *  Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations
  */
 @property (nonatomic, assign) BOOL fetchAllChanges;
 
 @property (nonatomic, copy, nullable) void (^recordZoneWithIDChangedBlock)(CKRecordZoneID *zoneID);
 @property (nonatomic, copy, nullable) void (^recordZoneWithIDWasDeletedBlock)(CKRecordZoneID *zoneID);
 
-/*! @abstract If this block is set it will be called instead of `recordZoneWithIDWasDeletedBlock` if the user deleted this zone via the iCloud storage UI.
+/*! @abstract If this block is set it will be called instead of @c recordZoneWithIDWasDeletedBlock if the user deleted this zone via the iCloud storage UI.
  *
  *  @discussion This is an indication that the user wanted all data deleted, so local cached data should be wiped and not re-uploaded to the server.
+ *  Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations
  */
 @property (nonatomic, copy, nullable) void (^recordZoneWithIDWasPurgedBlock)(CKRecordZoneID *zoneID) API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(4.0));
 
+//! @discussion Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
 @property (nonatomic, copy, nullable) void (^changeTokenUpdatedBlock)(CKServerChangeToken * serverChangeToken);
 
 /*! @abstract This block is called when the operation completes.
  *
- *  @discussion Clients are responsible for saving the change token at the end of the operation and passing it in to the next call to `CKFetchDatabaseChangesOperation`.
- *  If the server returns a `CKErrorChangeTokenExpired` error, the `previousServerChangeToken` value was too old and the client should toss its local cache and re-fetch the changes in this record zone starting with a nil `previousServerChangeToken`.
- *  If `moreComing` is true then the server wasn't able to return all the changes in this response. Another `CKFetchDatabaseChangesOperation` operation should be run with the `previousServerChangeToken` token from this operation.
+ *  @discussion Clients are responsible for saving the change token at the end of the operation and passing it in to the next call to @c CKFetchDatabaseChangesOperation.
+ *  If the server returns a @c CKErrorChangeTokenExpired error, the @c previousServerChangeToken value was too old and the client should toss its local cache and re-fetch the changes in this record zone starting with a nil @c previousServerChangeToken.
+ *  If @c moreComing is true then the server wasn't able to return all the changes in this response. Another @c CKFetchDatabaseChangesOperation operation should be run with the @c previousServerChangeToken token from this operation.
+ *  Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations
  */
 @property (nonatomic, copy, nullable) void (^fetchDatabaseChangesCompletionBlock)(CKServerChangeToken * _Nullable serverChangeToken, BOOL moreComing, NSError * _Nullable operationError);
 
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchNotificationChangesOperation.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchNotificationChangesOperation.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchNotificationChangesOperation.h	2020-07-30 18:54:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchNotificationChangesOperation.h	2020-08-13 07:35:30.000000000 -0400
@@ -15,7 +15,7 @@
  *
  *  @abstract An operation that fetches all notification changes.
  *
- *  @discussion If a change token from a previous `CKFetchNotificationChangesOperation` is passed in, only the notifications that have changed since that token will be fetched.
+ *  @discussion If a change token from a previous @c CKFetchNotificationChangesOperation is passed in, only the notifications that have changed since that token will be fetched.
  *  If this is your first fetch, pass nil for the change token.
  *  Change tokens are opaque tokens and clients should not infer any behavior based on their content.
  */
@@ -31,18 +31,23 @@
 
 /*! @abstract If true, then the server wasn't able to return all the changes in this response.
  *
- *  @discussion Will be set before `fetchNotificationChangesCompletionBlock` is called.
- *  Another `CKFetchNotificationChangesOperation` operation should be run with the updated `serverChangeToken` token from this operation.
+ *  @discussion Will be set before @c fetchNotificationChangesCompletionBlock is called.
+ *  Another @c CKFetchNotificationChangesOperation operation should be run with the updated @c serverChangeToken token from this operation.
  */
 @property (nonatomic, readonly, assign) BOOL moreComing;
 
+/*! @abstract Called once for each updated notification fetch from the server
+ *
+ *  @discussion Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
+ */
 @property (nonatomic, copy, nullable) void (^notificationChangedBlock)(CKNotification *notification);
 
 /*! @abstract This block is called when the operation completes.
  *
- *  @discussion Clients are responsible for saving the change token at the end of the operation and passing it in to the next call to `CKFetchNotificationChangesOperation`.
+ *  @discussion Clients are responsible for saving the change token at the end of the operation and passing it in to the next call to @c CKFetchNotificationChangesOperation.
  *  Note that a fetch can fail partway. If that happens, an updated change token may be returned in the completion block so that already fetched notifications don't need to be re-downloaded on a subsequent operation.
- *  If the server returns a `CKErrorChangeTokenExpired` error, the `previousServerChangeToken` value was too old and the client should toss its local cache and re-fetch notification changes starting with a nil `previousServerChangeToken`.
+ *  If the server returns a @c CKErrorChangeTokenExpired error, the @c previousServerChangeToken value was too old and the client should toss its local cache and re-fetch notification changes starting with a nil @c previousServerChangeToken.
+ *  Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
  */
 @property (nonatomic, copy, nullable) void (^fetchNotificationChangesCompletionBlock)(CKServerChangeToken * _Nullable serverChangeToken, NSError * _Nullable operationError);
 
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchRecordChangesOperation.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchRecordChangesOperation.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchRecordChangesOperation.h	2020-07-30 18:54:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchRecordChangesOperation.h	2020-08-13 07:35:29.000000000 -0400
@@ -19,7 +19,7 @@
  *
  *  This operation will fetch records changes in the given record zone.
  *
- *  If a change token from a previous `CKFetchRecordChangesOperation` is passed in, only the records that have changed since that token will be fetched.
+ *  If a change token from a previous @c CKFetchRecordChangesOperation is passed in, only the records that have changed since that token will be fetched.
  *  If this is your first fetch or if you wish to re-fetch all records, pass nil for the change token.
  *  Change tokens are opaque tokens and clients should not infer any behavior based on their content
  */
@@ -37,11 +37,14 @@
 /*! @abstract Declares which user-defined keys should be fetched and added to the resulting CKRecords.
  *
  *  @discussion If nil, declares the entire record should be downloaded. If set to an empty array, declares that no user fields should be downloaded.
- *  Defaults to nil.
+ *  Defaults to @c nil.
  */
 @property (nonatomic, copy, nullable) NSArray<CKRecordFieldKey> *desiredKeys;
 
+//! @discussion Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
 @property (nonatomic, copy, nullable) void (^recordChangedBlock)(CKRecord *record);
+
+//! @discussion Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
 @property (nonatomic, copy, nullable) void (^recordWithIDWasDeletedBlock)(CKRecordID *recordID);
 
 /*! @abstract If true, then the server wasn't able to return all the changes in this response.
@@ -53,10 +56,11 @@
 
 /*! @abstract This block is called when the operation completes.
  *
- *  @discussion Clients are responsible for saving the change token at the end of the operation and passing it in to the next call to `CKFetchRecordChangesOperation`.
+ *  @discussion Clients are responsible for saving the change token at the end of the operation and passing it in to the next call to @c CKFetchRecordChangesOperation.
  *  Note that a fetch can fail partway. If that happens, an updated change token may be returned in the completion block so that already fetched records don't need to be re-downloaded on a subsequent operation.
- *  The `clientChangeTokenData` from the most recent `CKModifyRecordsOperation` is also returned, or nil if none was provided.
- *  If the server returns a `CKErrorChangeTokenExpired` error, the `previousServerChangeToken` value was too old and the client should toss its local cache and re-fetch the changes in this record zone starting with a nil `previousServerChangeToken`.
+ *  The @c clientChangeTokenData from the most recent @c CKModifyRecordsOperation is also returned, or nil if none was provided.
+ *  If the server returns a @c CKErrorChangeTokenExpired error, the @c previousServerChangeToken value was too old and the client should toss its local cache and re-fetch the changes in this record zone starting with a nil @c previousServerChangeToken.
+ *  Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
  */
 @property (nonatomic, copy, nullable) void (^fetchRecordChangesCompletionBlock)(CKServerChangeToken * _Nullable serverChangeToken, NSData * _Nullable clientChangeTokenData, NSError * _Nullable operationError);
 
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchRecordZoneChangesOperation.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchRecordZoneChangesOperation.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchRecordZoneChangesOperation.h	2020-07-31 13:10:41.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchRecordZoneChangesOperation.h	2020-08-13 13:17:55.000000000 -0400
@@ -15,8 +15,8 @@
 
 /*! @abstract This operation will fetch records changes across the given record zones
  *
- *  @discussion For each `previousServerChangeToken` passed in with a `CKFetchRecordZoneChangesConfiguration`, only records that have changed since that anchor will be fetched.
- *  If this is your first fetch of a zone or if you wish to re-fetch all records within a zone, do not include a `previousServerChangeToken`.
+ *  @discussion For each @c previousServerChangeToken passed in with a @c CKFetchRecordZoneChangesConfiguration, only records that have changed since that anchor will be fetched.
+ *  If this is your first fetch of a zone or if you wish to re-fetch all records within a zone, do not include a @c previousServerChangeToken.
  *  Change tokens are opaque tokens and clients should not infer any behavior based on their content.
  */
 API_AVAILABLE(macos(10.12), ios(10.0), tvos(10.0), watchos(3.0))
@@ -30,30 +30,35 @@
 
 /*! @abstract Determines if the opertaion should fetch all changes from the server before completing.
  *
- *  @discussion When set to YES, this operation will send repeated requests to the server until all record changes have been fetched. `recordZoneChangeTokensUpdatedBlock` will be invoked periodically, to give clients an updated change token so that already-fetched record changes don't need to be re-fetched on a subsequent operation. `recordZoneFetchCompletionBlock` will only be called once and `moreComing` will always be NO.
+ *  @discussion When set to YES, this operation will send repeated requests to the server until all record changes have been fetched. @c recordZoneChangeTokensUpdatedBlock will be invoked periodically, to give clients an updated change token so that already-fetched record changes don't need to be re-fetched on a subsequent operation. @c recordZoneFetchCompletionBlock will only be called once and @c moreComing will always be NO.
  *
- *  When set to NO, it is the responsibility of the caller to issue subsequent fetch-changes operations when `moreComing` is YES in a `recordZoneFetchCompletionBlock` invocation.
+ *  When set to NO, it is the responsibility of the caller to issue subsequent fetch-changes operations when @c moreComing is YES in a @c recordZoneFetchCompletionBlock invocation.
  *
- *  `fetchAllChanges` is YES by default
+ *  @c fetchAllChanges is YES by default
  */
 @property (nonatomic, assign) BOOL fetchAllChanges;
 
+//! @discussion Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
 @property (nonatomic, copy, nullable) void (^recordChangedBlock)(CKRecord *record);
+
+//! @discussion Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
 @property (nonatomic, copy, nullable) void (^recordWithIDWasDeletedBlock)(CKRecordID *recordID, CKRecordType recordType);
 
-/*! @discussion Clients are responsible for saving this per-recordZone `serverChangeToken` and passing it in to the next call to `CKFetchRecordZoneChangesOperation`.
+/*! @discussion Clients are responsible for saving this per-recordZone @c serverChangeToken and passing it in to the next call to @c CKFetchRecordZoneChangesOperation.
  *  Note that a fetch can fail partway. If that happens, an updated change token may be returned in this block so that already fetched records don't need to be re-downloaded on a subsequent operation.
- *  `recordZoneChangeTokensUpdatedBlock` will not be called after the last batch of changes in a zone; the `recordZoneFetchCompletionBlock` block will be called instead.
- *  The `clientChangeTokenData` from the most recent `CKModifyRecordsOperation` issued on this zone is also returned, or nil if none was provided.
- *  If the server returns a `CKErrorChangeTokenExpired` error, the `serverChangeToken` used for this record zone when initting this operation was too old and the client should toss its local cache and re-fetch the changes in this record zone starting with a nil `serverChangeToken`.
- *  `recordZoneChangeTokensUpdatedBlock` will not be called if `fetchAllChanges` is NO.
+ *  @c recordZoneChangeTokensUpdatedBlock will not be called after the last batch of changes in a zone; the @c recordZoneFetchCompletionBlock block will be called instead.
+ *  The @c clientChangeTokenData from the most recent @c CKModifyRecordsOperation issued on this zone is also returned, or nil if none was provided.
+ *  If the server returns a @c CKErrorChangeTokenExpired error, the @c serverChangeToken used for this record zone when initting this operation was too old and the client should toss its local cache and re-fetch the changes in this record zone starting with a nil @c serverChangeToken.
+ *  @c recordZoneChangeTokensUpdatedBlock will not be called if @c fetchAllChanges is NO.
+ *  Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
  */
 @property (nonatomic, copy, nullable) void (^recordZoneChangeTokensUpdatedBlock)(CKRecordZoneID *recordZoneID, CKServerChangeToken * _Nullable serverChangeToken, NSData * _Nullable clientChangeTokenData);
 @property (nonatomic, copy, nullable) void (^recordZoneFetchCompletionBlock)(CKRecordZoneID *recordZoneID, CKServerChangeToken * _Nullable serverChangeToken, NSData * _Nullable clientChangeTokenData, BOOL moreComing, NSError * _Nullable recordZoneError);
 
 /*! @abstract This block is called when the operation completes.
  *
- *  @discussion `serverChangeToken`s previously returned via a `recordZoneChangeTokensUpdatedBlock` or `recordZoneFetchCompletionBlock` invocation, along with the record changes that preceded it, are valid even if there is a subsequent `operationError`
+ *  @discussion @c serverChangeToken-s previously returned via a @c recordZoneChangeTokensUpdatedBlock or @c recordZoneFetchCompletionBlock invocation, along with the record changes that preceded it, are valid even if there is a subsequent @c operationError
+ *  Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
  */
 @property (nonatomic, copy, nullable) void (^fetchRecordZoneChangesCompletionBlock)(NSError * _Nullable operationError);
 
@@ -79,7 +84,7 @@
 /*! @abstract Declares which user-defined keys should be fetched and added to the resulting CKRecords.
  *
  *  @discussion If nil, declares the entire record should be downloaded. If set to an empty array, declares that no user fields should be downloaded.
- *  Defaults to nil.
+ *  Defaults to @c nil.
  */
 @property (nonatomic, copy, nullable) NSArray<CKRecordFieldKey> *desiredKeys;
 @end
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchRecordZonesOperation.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchRecordZonesOperation.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchRecordZonesOperation.h	2020-07-30 18:53:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchRecordZonesOperation.h	2020-08-13 07:35:29.000000000 -0400
@@ -23,9 +23,10 @@
 
 /*! @abstract This block is called when the operation completes.
  *
- *  @discussion The [NSOperation completionBlock] will also be called if both are set.
- *  If the error is `CKErrorPartialFailure`, the error's userInfo dictionary contains a dictionary of zoneIDs to errors keyed off of `CKPartialErrorsByItemIDKey`.
-*/
+ *  @discussion The @code -[NSOperation completionBlock] @endcode will also be called if both are set.
+ *  If the error is @c CKErrorPartialFailure, the error's userInfo dictionary contains a dictionary of zoneIDs to errors keyed off of @c CKPartialErrorsByItemIDKey.
+ *  Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations
+ */
 @property (nonatomic, copy, nullable) void (^fetchRecordZonesCompletionBlock)(NSDictionary<CKRecordZoneID *, CKRecordZone *> * _Nullable recordZonesByZoneID, NSError * _Nullable operationError);
 
 @end
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchRecordsOperation.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchRecordsOperation.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchRecordsOperation.h	2020-07-30 18:54:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchRecordsOperation.h	2020-08-13 07:35:29.000000000 -0400
@@ -23,7 +23,7 @@
 /*! @abstract Declares which user-defined keys should be fetched and added to the resulting CKRecords.
  *
  *  @discussion If nil, declares the entire record should be downloaded. If set to an empty array, declares that no user fields should be downloaded.
- *  Defaults to nil.
+ *  Defaults to @c nil.
  */
 @property (nonatomic, copy, nullable) NSArray<CKRecordFieldKey> *desiredKeys;
 
@@ -31,16 +31,22 @@
  *
  *  @discussion This method is called at least once with a progress of 1.0 for every record. Intermediate progress is only reported for records that contain assets.
  *  It is possible for progress to regress when a retry is automatically triggered.
-*/
+ *  Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
+ */
 @property (nonatomic, copy, nullable) void (^perRecordProgressBlock)(CKRecordID *recordID, double progress);
-/*! Called on success or failure for each record. */
+
+/*! @abstract Called on success or failure for each record.
+ *
+ * @discussion Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
+ */
 @property (nonatomic, copy, nullable) void (^perRecordCompletionBlock)(CKRecord * _Nullable record, CKRecordID * _Nullable recordID, NSError * _Nullable error);
 
 /*! @abstract This block is called when the operation completes.
  *
- *  @discussion The [NSOperation completionBlock] will also be called if both are set.
- *  If the error is `CKErrorPartialFailure`, the error's userInfo dictionary contains a dictionary of recordIDs to errors keyed off of `CKPartialErrorsByItemIDKey`.
-*/
+ *  @discussion The @code -[NSOperation completionBlock] @endcode will also be called if both are set.
+ *  If the error is @c CKErrorPartialFailure, the error's userInfo dictionary contains a dictionary of recordIDs to errors keyed off of @c CKPartialErrorsByItemIDKey.
+ *  Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
+ */
 @property (nonatomic, copy, nullable) void (^fetchRecordsCompletionBlock)(NSDictionary<CKRecordID * , CKRecord *> * _Nullable recordsByRecordID, NSError * _Nullable operationError);
 
 @end
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchShareMetadataOperation.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchShareMetadataOperation.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchShareMetadataOperation.h	2020-07-30 18:54:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchShareMetadataOperation.h	2020-08-13 07:35:30.000000000 -0400
@@ -14,7 +14,7 @@
 
 /*! @class CKFetchShareMetadataOperation
  *
- *  @abstract Fetch the `CKShareMetadata` for a share URL.
+ *  @abstract Fetch the @c CKShareMetadata for a share URL.
  *
  *  @discussion Since you can't know what container this share is in before you fetch its metadata, you may run this operation in any container you have access to
  */
@@ -26,23 +26,32 @@
 
 @property (nonatomic, copy, nullable) NSArray<NSURL *> *shareURLs;
 
-/*! @abstract If set to YES, the resulting `CKShareMetadata` will have a `rootRecord` object filled out.
+/*! @abstract If set to YES, the resulting @c CKShareMetadata will have a @c rootRecord object filled out.
  *
- *  @discussion Defaults to NO.
- *  The resulting `CKShareMetadata` will have a `rootRecordID` property regardless of the value of this property.
+ *  @discussion Defaults to @c NO.
+ *  The resulting @c CKShareMetadata will have a @c rootRecordID property regardless of the value of this property.
  */
 @property (nonatomic, assign) BOOL shouldFetchRootRecord;
 
-/*! @abstract Declares which user-defined keys should be fetched and added to the resulting `rootRecord`.
+/*! @abstract Declares which user-defined keys should be fetched and added to the resulting @c rootRecord.
  *
- *  @discussion Only consulted if `shouldFetchRootRecord` is YES.
+ *  @discussion Only consulted if @c shouldFetchRootRecord is @c YES.
  *  If nil, declares the entire root record should be downloaded. If set to an empty array, declares that no user fields should be downloaded.
- *  Defaults to nil.
+ *  Defaults to @c nil.
  */
 @property (nonatomic, copy, nullable) NSArray<CKRecordFieldKey> *rootRecordDesiredKeys;
 
+/*! @abstract Called once for each share URL that the server processed
+ *
+ *  @discussion Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
+ */
 @property (nonatomic, copy, nullable) void (^perShareMetadataBlock)(NSURL *shareURL, CKShareMetadata * _Nullable shareMetadata, NSError * _Nullable error);
 
+/*! @abstract This block is called when the operation completes.
+ *
+ *  @discussion The @code -[NSOperation completionBlock] @endcode will also be called if both are set.
+ *  Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
+ */
 @property (nonatomic, copy, nullable) void (^fetchShareMetadataCompletionBlock)(NSError * _Nullable operationError);
 
 @end
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchShareParticipantsOperation.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchShareParticipantsOperation.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchShareParticipantsOperation.h	2020-07-30 18:54:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchShareParticipantsOperation.h	2020-08-13 07:35:29.000000000 -0400
@@ -19,12 +19,17 @@
 
 @property (nonatomic, copy, nullable) NSArray<CKUserIdentityLookupInfo *> *userIdentityLookupInfos;
 
+/*! @abstract Called once for each share participant created from a submitted user identity lookup info.
+ *
+ *  @discussion Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
+ */
 @property (nonatomic, copy, nullable) void (^shareParticipantFetchedBlock)(CKShareParticipant *participant);
 
 /*! @abstract This block is called when the operation completes.
  *
- *  @discussion The [NSOperation completionBlock] will also be called if both are set.
- *  If the error is `CKErrorPartialFailure`, the error's userInfo dictionary contains a dictionary of lookup infos to errors keyed off of `CKPartialErrorsByItemIDKey`.
+ *  @discussion The @code -[NSOperation completionBlock] @endcode will also be called if both are set.
+ *  If the error is @c CKErrorPartialFailure, the error's userInfo dictionary contains a dictionary of lookup infos to errors keyed off of @c CKPartialErrorsByItemIDKey.
+ *  Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
  */
 @property (nonatomic, copy, nullable) void (^fetchShareParticipantsCompletionBlock)(NSError * _Nullable operationError);
 
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchSubscriptionsOperation.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchSubscriptionsOperation.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchSubscriptionsOperation.h	2020-07-30 18:53:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchSubscriptionsOperation.h	2020-08-13 07:35:29.000000000 -0400
@@ -23,9 +23,10 @@
 
 /*! @abstract This block is called when the operation completes.
  *
- *  @discussion The [NSOperation completionBlock] will also be called if both are set.
- *  If the error is `CKErrorPartialFailure`, the error's userInfo dictionary contains a dictionary of subscriptionID to errors keyed off of `CKPartialErrorsByItemIDKey`.
-*/
+ *  @discussion The @code -[NSOperation completionBlock] @endcode will also be called if both are set.
+ *  If the error is @c CKErrorPartialFailure, the error's userInfo dictionary contains a dictionary of subscriptionID to errors keyed off of @c CKPartialErrorsByItemIDKey.
+ *  Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
+ */
 @property (nonatomic, copy, nullable) void (^fetchSubscriptionCompletionBlock)(NSDictionary<CKSubscriptionID, CKSubscription *> * _Nullable subscriptionsBySubscriptionID, NSError * _Nullable operationError);
 
 @end
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchWebAuthTokenOperation.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchWebAuthTokenOperation.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchWebAuthTokenOperation.h	2020-07-30 18:53:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKFetchWebAuthTokenOperation.h	2020-08-13 07:35:28.000000000 -0400
@@ -22,6 +22,7 @@
 /*! APIToken is expected to be set before you begin this operation. */
 @property (nonatomic, copy, nullable) NSString *APIToken;
 
+//! @discussion Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
 @property (nonatomic, copy, nullable) void (^fetchWebAuthTokenCompletionBlock)(NSString * _Nullable webAuthToken, NSError * _Nullable operationError);
 
 @end
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKMarkNotificationsReadOperation.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKMarkNotificationsReadOperation.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKMarkNotificationsReadOperation.h	2020-07-30 18:54:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKMarkNotificationsReadOperation.h	2020-08-13 07:35:30.000000000 -0400
@@ -20,6 +20,11 @@
 
 @property (nonatomic, copy, nullable) NSArray<CKNotificationID *> *notificationIDs;
 
+/*! @abstract This block is called when the operation completes.
+ *
+ *  @discussion The @code -[NSOperation completionBlock] @endcode will also be called if both are set.
+ *  Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
+ */
 @property (nonatomic, copy, nullable) void (^markNotificationsReadCompletionBlock)(NSArray<CKNotificationID *> * _Nullable notificationIDsMarkedRead, NSError * _Nullable operationError);
 
 @end
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKModifyBadgeOperation.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKModifyBadgeOperation.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKModifyBadgeOperation.h	2020-07-30 18:54:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKModifyBadgeOperation.h	2020-08-13 07:35:29.000000000 -0400
@@ -19,7 +19,8 @@
 
 /*! @abstract This block is called when the operation completes.
  *
- *  @discussion The [NSOperation completionBlock] will also be called if both are set.
+ *  @discussion The @code -[NSOperation completionBlock] @endcode will also be called if both are set.
+ *  Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
  */
 @property (nonatomic, copy, nullable) void (^modifyBadgeCompletionBlock)(NSError * _Nullable operationError);
 
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKModifyRecordZonesOperation.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKModifyRecordZonesOperation.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKModifyRecordZonesOperation.h	2020-07-30 18:54:01.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKModifyRecordZonesOperation.h	2020-08-13 07:35:30.000000000 -0400
@@ -22,9 +22,10 @@
 
 /*! @abstract This block is called when the operation completes.
  *
- *  @discussion The [NSOperation completionBlock] will also be called if both are set.
- *  If the error is `CKErrorPartialFailure`, the error's userInfo dictionary contains a dictionary of recordZoneIDs to errors keyed off of `CKPartialErrorsByItemIDKey`.
+ *  @discussion The @code -[NSOperation completionBlock] @endcode will also be called if both are set.
+ *  If the error is @c CKErrorPartialFailure, the error's userInfo dictionary contains a dictionary of recordZoneIDs to errors keyed off of @c CKPartialErrorsByItemIDKey.
  *  This call happens as soon as the server has seen all record changes, and may be invoked while the server is processing the side effects of those changes.
+ *  Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
  */
 @property (nonatomic, copy, nullable) void (^modifyRecordZonesCompletionBlock)(NSArray<CKRecordZone *> * _Nullable savedRecordZones, NSArray<CKRecordZoneID *> * _Nullable deletedRecordZoneIDs, NSError * _Nullable operationError);
 
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKModifyRecordsOperation.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKModifyRecordsOperation.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKModifyRecordsOperation.h	2020-07-30 18:55:31.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKModifyRecordsOperation.h	2020-08-13 13:11:42.000000000 -0400
@@ -15,7 +15,7 @@
  *
  *  @constant CKRecordSaveIfServerRecordUnchanged
  *  @discussion Locally-edited keys are sent to the server.
- *  If the record on the server has been modified, fail the write and return an error. A CKShare's participants array is always treated as `CKRecordSaveIfServerRecordUnchanged`, regardless of the `savePolicy` of the operation that modifies the share.
+ *  If the record on the server has been modified, fail the write and return an error. A CKShare's participants array is always treated as @c CKRecordSaveIfServerRecordUnchanged, regardless of the @c savePolicy of the operation that modifies the share.
  *
  *  @constant CKRecordSaveChangedKeys
  *  @discussion Locally-edited keys are written to the server.
@@ -25,7 +25,7 @@
  *  @discussion All local keys are written to the server.
  *  Any unseen changes on the server will be overwritten to the local values.  Keys present only on the server remain unchanged. There are two common ways in which a server record will contain keys not present locally:
  *  1 - Since you've fetched this record, another client has added a new key to the record.
- *  2 - The presence of `desiredKeys` on the fetch / query that returned this record meant that only a portion of the record's keys were downloaded.
+ *  2 - The presence of @c desiredKeys on the fetch / query that returned this record meant that only a portion of the record's keys were downloaded.
  */
 
 typedef NS_ENUM(NSInteger, CKRecordSavePolicy) {
@@ -43,7 +43,7 @@
 @property (nonatomic, copy, nullable) NSArray<CKRecord *> *recordsToSave;
 @property (nonatomic, copy, nullable) NSArray<CKRecordID *> *recordIDsToDelete;
 
-/*! The default value is `CKRecordSaveIfServerRecordUnchanged`. */
+/*! The default value is @c CKRecordSaveIfServerRecordUnchanged. */
 @property (nonatomic, assign) CKRecordSavePolicy savePolicy;
 
 /*! @discussion This property is kept by the server to identify the last known request from this client.
@@ -54,8 +54,8 @@
 /*! @abstract  Determines whether the batch should fail atomically or not.
  *
  *  @discussion YES by default.
- *  Server-side write atomicity is only enforced on zones that have `CKRecordZoneCapabilityAtomic`.
- *  If `isAtomic` is YES, client-side checks are enforced regardless of the zone's capabilities.  (For example, if a record is malformed, and cannot be sent to the server, the client will forcibly fail all other records-to-be-modified in that zone)
+ *  Server-side write atomicity is only enforced on zones that have @c CKRecordZoneCapabilityAtomic.
+ *  If @c isAtomic is YES, client-side checks are enforced regardless of the zone's capabilities.  (For example, if a record is malformed, and cannot be sent to the server, the client will forcibly fail all other records-to-be-modified in that zone)
  */
 @property (nonatomic, assign) BOOL atomic NS_SWIFT_NAME(isAtomic);
 
@@ -63,17 +63,22 @@
  *
  *  @discussion This method is called at least once with a progress of 1.0 for every record. Intermediate progress is only reported for records that contain assets.
  *  It is possible for progress to regress when a retry is automatically triggered.
-*/
+ *  Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
+ */
 @property (nonatomic, copy, nullable) void (^perRecordProgressBlock)(CKRecord *record, double progress);
-/*! Called on success or failure for each record. */
+/*! @abstract Called on success or failure for each record.
+ *
+ *  @discussion Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
+ */
 @property (nonatomic, copy, nullable) void (^perRecordCompletionBlock)(CKRecord *record, NSError * _Nullable error);
 
 /*! @abstract This block is called when the operation completes.
  *
- *  @discussion The [NSOperation completionBlock] will also be called if both are set.
- *  If the error is `CKErrorPartialFailure`, the error's userInfo dictionary contains a dictionary of recordIDs to errors keyed off of `CKPartialErrorsByItemIDKey`.
+ *  @discussion The @code -[NSOperation completionBlock] @endcode will also be called if both are set.
+ *  If the error is @c CKErrorPartialFailure, the error's userInfo dictionary contains a dictionary of recordIDs to errors keyed off of @c CKPartialErrorsByItemIDKey.
  *  This call happens as soon as the server has seen all record changes, and may be invoked while the server is processing the side effects of those changes.
-*/
+ *  Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
+ */
 @property (nonatomic, copy, nullable) void (^modifyRecordsCompletionBlock)(NSArray<CKRecord *> * _Nullable savedRecords, NSArray<CKRecordID *> * _Nullable deletedRecordIDs, NSError * _Nullable operationError);
 
 @end
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKModifySubscriptionsOperation.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKModifySubscriptionsOperation.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKModifySubscriptionsOperation.h	2020-07-30 18:53:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKModifySubscriptionsOperation.h	2020-08-13 07:35:28.000000000 -0400
@@ -21,9 +21,10 @@
 
 /*! @abstract This block is called when the operation completes.
  *
- *  @discussion The [NSOperation completionBlock] will also be called if both are set.
- *  If the error is `CKErrorPartialFailure`, the error's userInfo dictionary contains a dictionary of subscriptionIDs to errors keyed off of `CKPartialErrorsByItemIDKey`.
-*/
+ *  @discussion The @code -[NSOperation completionBlock] @endcode will also be called if both are set.
+ *  If the error is @c CKErrorPartialFailure, the error's userInfo dictionary contains a dictionary of subscriptionIDs to errors keyed off of @c CKPartialErrorsByItemIDKey.
+ *  Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
+ */
 @property (nonatomic, copy, nullable) void (^modifySubscriptionsCompletionBlock)(NSArray<CKSubscription *> * _Nullable savedSubscriptions, NSArray<CKSubscriptionID> * _Nullable deletedSubscriptionIDs, NSError * _Nullable operationError);
 
 @end
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKNotification.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKNotification.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKNotification.h	2020-07-30 08:15:22.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKNotification.h	2020-08-13 07:53:27.000000000 -0400
@@ -20,11 +20,11 @@
 
 /*! @enum CKNotificationType
  *
- *  @constant CKNotificationTypeQuery Generated by `CKQuerySubscriptions`
- *  @constant CKNotificationTypeRecordZone Generated by `CKRecordZoneSubscriptions`
+ *  @constant CKNotificationTypeQuery Generated by @c CKQuerySubscriptions
+ *  @constant CKNotificationTypeRecordZone Generated by @c CKRecordZoneSubscriptions
  *  @constant CKNotificationTypeReadNotification Indicates a notification that a client had previously marked as read
- *  @constant CKNotificationTypeDatabase Generated by `CKDatabaseSubscriptions`
-*/
+ *  @constant CKNotificationTypeDatabase Generated by @c CKDatabaseSubscriptions
+ */
 typedef NS_ENUM(NSInteger, CKNotificationType) {
     CKNotificationTypeQuery            = 1,
     CKNotificationTypeRecordZone       = 2,
@@ -53,8 +53,8 @@
 
 /*! @abstract Whether or not the notification fully represents what the server wanted to send.
  *
- * @discussion Push notifications have a limited size.  In some cases, CloudKit servers may not be able to send you a full `CKNotification`'s worth of info in one push.  In those cases, isPruned returns YES.  The order in which we'll drop properties is defined in each `CKNotification` subclass below.
- * The `CKNotification` can be obtained in full via a `CKFetchNotificationChangesOperation`
+ * @discussion Push notifications have a limited size.  In some cases, CloudKit servers may not be able to send you a full @c CKNotification's worth of info in one push.  In those cases, isPruned returns YES.  The order in which we'll drop properties is defined in each @c CKNotification subclass below.
+ * The @c CKNotification can be obtained in full via a @c CKFetchNotificationChangesOperation
  */
 @property (nonatomic, readonly, assign) BOOL isPruned;
 
@@ -112,8 +112,8 @@
 
 /*! @class CKQueryNotification
  *
- *  @discussion `notificationType` == `CKNotificationTypeQuery`
- *  When properties must be dropped (see `isPruned`), here's the order of importance.  The most important properties are first, they'll be the last ones to be dropped.
+ *  @discussion @c notificationType == @c CKNotificationTypeQuery
+ *  When properties must be dropped (see @c isPruned), here's the order of importance.  The most important properties are first, they'll be the last ones to be dropped.
  *  - notificationID
  *  - badge
  *  - alertLocalizationKey
@@ -142,7 +142,7 @@
 
 /*! @abstract A set of key->value pairs for creates and updates.
  *
- * @discussion You request the server fill out this property via the `desiredKeys` property of `CKNotificationInfo`
+ * @discussion You request the server fill out this property via the @c desiredKeys property of @c CKNotificationInfo
  */
 @property (nonatomic, readonly, copy, nullable) NSDictionary<NSString *, id> *recordFields;
 
@@ -155,8 +155,8 @@
 
 /*! @class CKRecordZoneNotification
  *
- *  @discussion `notificationType` == `CKNotificationTypeRecordZone`
- *  When properties must be dropped (see `isPruned`), here's the order of importance.  The most important properties are first, they'll be the last ones to be dropped.
+ *  @discussion @c notificationType == @c CKNotificationTypeRecordZone
+ *  When properties must be dropped (see @c isPruned), here's the order of importance.  The most important properties are first, they'll be the last ones to be dropped.
  *  - notificationID
  *  - badge
  *  - alertLocalizationKey
@@ -189,8 +189,8 @@
 
 /*! @class CKDatabaseNotification
  *
- *  @discussion `notificationType` == `CKNotificationTypeDatabase`
- *  When properties must be dropped (see `isPruned`), here's the order of importance.  The most important properties are first, they'll be the last ones to be dropped.
+ *  @discussion @c notificationType == @c CKNotificationTypeDatabase
+ *  When properties must be dropped (see @c isPruned), here's the order of importance.  The most important properties are first, they'll be the last ones to be dropped.
  *  - notificationID
  *  - badge
  *  - alertLocalizationKey
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKOperation.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKOperation.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKOperation.h	2020-07-30 18:55:30.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKOperation.h	2020-08-13 13:17:55.000000000 -0400
@@ -38,6 +38,7 @@
 /*! @abstract This callback is called after a long lived operation has begun running and is persisted.
  *
  *  @discussion Once this callback is called the operation will continue running even if the current process exits.
+ *  Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
  */
 @property (nonatomic, copy, nullable) void (^longLivedOperationWasPersistedBlock)(void) API_AVAILABLE(macos(10.12), ios(9.3), tvos(9.2), watchos(3.0));
 
@@ -96,12 +97,12 @@
 @property (nonatomic, assign) NSQualityOfService qualityOfService;
 
 
-/*! Defaults to YES */
+/*! Defaults to @c YES */
 @property (nonatomic, assign) BOOL allowsCellularAccess;
 
 /*! @discussion Long lived operations will continue running even if your process exits. If your process remains alive for the lifetime of the long lived operation its behavior is the same as a regular operation.
  *
- *  Long lived operations can be fetched and replayed from the container via the `fetchAllLongLivedOperations:` and `fetchLongLivedOperationsWithIDs:` APIs.
+ *  Long lived operations can be fetched and replayed from the container via the @c fetchAllLongLivedOperations: and @c fetchLongLivedOperationsWithIDs: APIs.
  *
  *  Long lived operations persist until their -[NSOperation completionBlock] returns or until the operation is cancelled.
  *  Long lived operations may be garbage collected 24 hours after they finish running if no client has replayed them.
@@ -114,11 +115,11 @@
  *  The default value is 60.
  *
  * @see NSURLSessionConfiguration.timeoutIntervalForRequest
-*/
+ */
 @property (nonatomic, assign) NSTimeInterval timeoutIntervalForRequest;
 
 /*! @discussion If set, overrides the timeout interval for any network resources retrieved by this operation.
- *  If not explicitly set, defaults to a value based on the operation's qualityOfService
+ *  If not explicitly set, defaults to a value based on the operation's @c qualityOfService
  *
  * @see NSURLSessionConfiguration.timeoutIntervalForResource
  */
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKOperationGroup.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKOperationGroup.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKOperationGroup.h	2020-07-31 13:10:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKOperationGroup.h	2020-08-13 13:11:41.000000000 -0400
@@ -43,7 +43,7 @@
  *  - doing an incremental fetch of data in response to a push notification
  *  - saving several records due to a user saving a calendar event
  *
- *  You associate CKOperationGroups with CKOperations by setting the CKOperation.group property.  Create a new CKOperationGroup instance for each distinct user action.
+ *  You associate @c CKOperationGroup s with@c  CKOperation s by setting the @c CKOperation.group property.  Create a new @c CKOperationGroup instance for each distinct user action.
  */
 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(4.0))
 @interface CKOperationGroup : NSObject <NSSecureCoding>
@@ -51,9 +51,9 @@
 - (instancetype)init NS_DESIGNATED_INITIALIZER;
 - (instancetype)initWithCoder:(NSCoder *)aDecoder NS_DESIGNATED_INITIALIZER;
 
-/*! @abstract This is an identifier unique to this CKOperationGroup
+/*! @abstract This is an identifier unique to this @c CKOperationGroup
  *
- *  @discussion This value is chosen by the system, and will be unique to this instance of a CKOperationGroup.  This identifier will be sent to Apple's servers, and can be used to identify any server-side logging associated with this operation group.
+ *  @discussion This value is chosen by the system, and will be unique to this instance of a @c CKOperationGroup.  This identifier will be sent to Apple's servers, and can be used to identify any server-side logging associated with this operation group.
  */
 @property (nonatomic, readonly, copy) NSString *operationGroupID;
  
@@ -65,37 +65,37 @@
 
 /*! @abstract Describes the user action attributed to the operation group.
  *
- *  @discussion `name` should describe the type of work being done.  Some examples:
+ *  @discussion @c name should describe the type of work being done.  Some examples:
  *  "Initial Fetch"
  *  "Incremental Fetch"
  *  "Saving User-Entered Record"
- *  This string will be sent to Apple servers to provide aggregate reporting for CKOperationGroups and therefore must not include personally identifying data.
-*/
+ *  This string will be sent to Apple servers to provide aggregate reporting for @c CKOperationGroup s and therefore must not include personally identifying data.
+ */
 @property (atomic, copy, nullable) NSString *name;
 
 /*! @abstract Describes an application-specific "number of elements" associated with the operation group.
  *
- *  @discussion `quantity` is intended to show the app-specific count of items contained within the operation group.  It is your job to assign meaning to this value.  For example, if an app created an operation group to save 3 calendar events the user had created, the app might want to set this to "3".  This value is not shown to your users, it's meant to aid your development and debugging.  This value will be reported in the CloudKit Dashboard's log entries for all operations associated with this operation group.
+ *  @discussion @c quantity is intended to show the app-specific count of items contained within the operation group.  It is your job to assign meaning to this value.  For example, if an app created an operation group to save 3 calendar events the user had created, the app might want to set this to "3".  This value is not shown to your users, it's meant to aid your development and debugging.  This value will be reported in the CloudKit Dashboard's log entries for all operations associated with this operation group.
  */
 @property (atomic, assign) NSUInteger quantity;
 
 /*! @abstract Estimated size of traffic being uploaded to the CloudKit Server
  *
- *  @discussion Inform the system how much data you plan on transferring.  Obviously, these won't be exact.  Be as accurate as possible, but even an order-of-magnitude estimate is better than no value.  The system will consult these values when scheduling discretionary network requests (see the description of CKOperationConfiguration -> qualityOfService).
+ *  @discussion Inform the system how much data you plan on transferring.  Obviously, these won't be exact.  Be as accurate as possible, but even an order-of-magnitude estimate is better than no value.  The system will consult these values when scheduling discretionary network requests (see the description of @c CKOperationConfiguration.qualityOfService).
  *  Overestimating your workload means that an operation group issuing discretionary network requests may be delayed until network conditions are good.
  *  Underestimating your workload may cause the system to oversaturate a constrained connection, leading to network failures.
- *  You may update after the CKOperationGroup is created.  If it is increased, then subsequent CKOperations associated with this operation group may be delayed until network conditions are good.
- *  Defaults to CKOperationGroupTransferSizeUnknown
+ *  You may update after the @c CKOperationGroup is created.  If it is increased, then subsequent @c CKOperation s associated with this operation group may be delayed until network conditions are good.
+ *  Defaults to @c CKOperationGroupTransferSizeUnknown
  */
 @property (atomic, assign) CKOperationGroupTransferSize expectedSendSize;
 
 /*! @abstract Estimated size of traffic being downloaded from the CloudKit Server
  *
- *  @discussion Inform the system how much data you plan on transferring.  Obviously, these won't be exact.  Be as accurate as possible, but even an order-of-magnitude estimate is better than no value.  The system will consult these values when scheduling discretionary network requests (see the description of CKOperationConfiguration -> qualityOfService).
+ *  @discussion Inform the system how much data you plan on transferring.  Obviously, these won't be exact.  Be as accurate as possible, but even an order-of-magnitude estimate is better than no value.  The system will consult these values when scheduling discretionary network requests (see the description of @c CKOperationConfiguration.qualityOfService).
  *  Overestimating your workload means that an operation group issuing discretionary network requests may be delayed until network conditions are good.
  *  Underestimating your workload may cause the system to oversaturate a constrained connection, leading to network failures.
- *  You may update after the CKOperationGroup is created.  If it is increased, then subsequent CKOperations associated with this operation group may be delayed until network conditions are good.
- *  Defaults to CKOperationGroupTransferSizeUnknown
+ *  You may update after the @c CKOperationGroup is created.  If it is increased, then subsequent @c CKOperation s associated with this operation group may be delayed until network conditions are good.
+ *  Defaults to @c CKOperationGroupTransferSizeUnknown
  */
 @property (atomic, assign) CKOperationGroupTransferSize expectedReceiveSize;
 
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKQuery.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKQuery.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKQuery.h	2020-07-30 18:54:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKQuery.h	2020-08-13 07:35:29.000000000 -0400
@@ -35,7 +35,7 @@
 + (instancetype)new NS_UNAVAILABLE;
 - (instancetype)initWithCoder:(NSCoder *)aDecoder NS_DESIGNATED_INITIALIZER;
 
-/*! Use `[NSPredicate predicateWithValue:YES]` / `NSPredicate(value: true)` if you want to query for all records of a given type. */
+/*! Use @code [NSPredicate predicateWithValue:YES] / NSPredicate(value: true) @endcode if you want to query for all records of a given type. */
 - (instancetype)initWithRecordType:(CKRecordType)recordType predicate:(NSPredicate *)predicate NS_DESIGNATED_INITIALIZER;
 
 @property (nonatomic, readonly, copy) CKRecordType recordType;
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKQueryOperation.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKQueryOperation.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKQueryOperation.h	2020-07-30 18:54:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKQueryOperation.h	2020-08-13 07:35:29.000000000 -0400
@@ -41,30 +41,32 @@
  */
 @property (nonatomic, copy, nullable) CKRecordZoneID *zoneID;
 
-/*! @discussion Defaults to `CKQueryOperationMaximumResults`.
- *  Queries may return fewer than `resultsLimit` in some scenarios:
- *  - There are legitimately fewer than `resultsLimit` number of records matching the query (and visible to the current user).
+/*! @discussion Defaults to @c CKQueryOperationMaximumResults.
+ *  Queries may return fewer than @c resultsLimit in some scenarios:
+ *  - There are legitimately fewer than @c resultsLimit number of records matching the query (and visible to the current user).
  *  - During the process of querying and fetching the results, some records were deleted, or became un-readable by the current user.
- *  When determining if there are more records to fetch, always check for the presence of a cursor in `queryCompletionBlock`.
+ *  When determining if there are more records to fetch, always check for the presence of a cursor in @c queryCompletionBlock.
  */
 @property (nonatomic, assign) NSUInteger resultsLimit;
 
 /*! @abstract Declares which user-defined keys should be fetched and added to the resulting CKRecords.
  *
  *  @discussion If nil, declares the entire record should be downloaded. If set to an empty array, declares that no user fields should be downloaded.
- *  Defaults to nil.
+ *  Defaults to @c nil.
  */
 @property (nonatomic, copy, nullable) NSArray<CKRecordFieldKey> *desiredKeys;
 
 /*! @abstract This block will be called once for every record that is returned as a result of the query.
  *
  *  @discussion The callbacks will happen in the order that the results were sorted in.
+ *  Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
  */
 @property (nonatomic, copy, nullable) void (^recordFetchedBlock)(CKRecord *record);
 
 /*! @abstract This block is called when the operation completes.
  *
- *  @discussion The [NSOperation completionBlock] will also be called if both are set.
+ *  @discussion The @code -[NSOperation completionBlock] @endcode will also be called if both are set.
+ *  Each @c CKOperation instance has a private serial queue. This queue is used for all callback block invocations.
  */
 @property (nonatomic, copy, nullable) void (^queryCompletionBlock)(CKQueryCursor * _Nullable cursor, NSError * _Nullable operationError);
 
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKRecord.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKRecord.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKRecord.h	2020-07-30 18:55:30.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKRecord.h	2020-08-13 07:37:14.000000000 -0400
@@ -54,7 +54,7 @@
 @property (nonatomic, readonly, copy, nullable) CKRecordID *lastModifiedUserRecordID;
 @property (nonatomic, readonly, copy, nullable) NSDate *modificationDate;
 
-/*! @discussion In addition to `objectForKey:` and `setObject:forKey:`, dictionary-style subscripting (`record[key]` and `record[key] = value`) can be used to get and set values.
+/*! @discussion In addition to @c objectForKey: and @c setObject:forKey:, dictionary-style subscripting (@c record[key] and @code record[key] = value @endcode) can be used to get and set values.
  *  Acceptable value object classes are:
  *  - CKReference
  *  - CKAsset
@@ -65,7 +65,7 @@
  *  - NSString
  *  - NSArray containing objects of any of the types above
  *
- *  Any other classes will result in an exception with name `NSInvalidArgumentException`.
+ *  Any other classes will result in an exception with name @c NSInvalidArgumentException.
  *
  *  Field keys starting with '_' are reserved. Attempting to set a key prefixed with a '_' will result in an error.
  *
@@ -88,23 +88,23 @@
 /*! A list of keys that have been modified on the local CKRecord instance */
 - (NSArray<CKRecordFieldKey> *)changedKeys;
 
-/*! @discussion `CKRecord` supports `NSSecureCoding`.  When you invoke `encodeWithCoder:` on a `CKRecord`, it encodes all its values.  Including the record values you've set.
- *  If you want to store a `CKRecord` instance locally, AND you're already storing the record values locally, that's overkill.  In that case, you can use `encodeSystemFieldsWithCoder:`.  This will encode all parts of a `CKRecord` except the record keys / values you have access to via the `changedKeys` and `objectForKey:` methods.
- *  If you use `initWithCoder:` to reconstitute a `CKRecord` you encoded via `encodeSystemFieldsWithCoder:`, then be aware that
+/*! @discussion @c CKRecord supports @c NSSecureCoding.  When you invoke @c encodeWithCoder: on a @c CKRecord, it encodes all its values.  Including the record values you've set.
+ *  If you want to store a @c CKRecord instance locally, AND you're already storing the record values locally, that's overkill.  In that case, you can use @c encodeSystemFieldsWithCoder:.  This will encode all parts of a @c CKRecord except the record keys / values you have access to via the @c changedKeys and @c objectForKey: methods.
+ *  If you use @c initWithCoder: to reconstitute a @c CKRecord you encoded via @c encodeSystemFieldsWithCoder:, then be aware that
  *  - any record values you had set on the original instance, but had not saved, will be lost
- *  - the reconstituted CKRecord's `changedKeys` will be empty
+ *  - the reconstituted CKRecord's @c changedKeys will be empty
  */
 - (void)encodeSystemFieldsWithCoder:(NSCoder *)coder;
 
-/*! @discussion The share property on a record can be set by creating a share using `-[CKShare initWithRootRecord:]`.
+/*! @discussion The share property on a record can be set by creating a share using @code -[CKShare initWithRootRecord:] @endcode.
  *
  *  The share property on a record will be removed when the corresponding CKShare is deleted from the server. Send this record in the same batch as the share delete and this record's share property will be updated.
  *
- *  Sharing is only supported in zones with the `CKRecordZoneCapabilitySharing` capability. The default zone does not support sharing.
+ *  Sharing is only supported in zones with the @c CKRecordZoneCapabilitySharing capability. The default zone does not support sharing.
  *
  *  If any records have a parent reference to this record, they are implicitly shared alongside this record.
  *
- *  Note that records in a parent chain must only exist within one share. If a child record already has a share reference set then you will get a `CKErrorAlreadyShared` error if you try to share any of that record's parents.
+ *  Note that records in a parent chain must only exist within one share. If a child record already has a share reference set then you will get a @c CKErrorAlreadyShared error if you try to share any of that record's parents.
  *
  *  Child records can be shared independently, even if they have a common parent.  For example:
  *  Record A has two child records, Record B and Record C.
@@ -134,16 +134,16 @@
  *
  *  @discussion When a record is shared, all children of that record are also shared.
  *
- *  A parent record reference must have `CKReferenceActionNone` set. You can create a separate reference with `CKReferenceActionDeleteSelf` if you would like your hierarchy cleaned up when the parent record is deleted.
+ *  A parent record reference must have @c CKReferenceActionNone set. You can create a separate reference with @c CKReferenceActionDeleteSelf if you would like your hierarchy cleaned up when the parent record is deleted.
  *
- *  The target of a parent reference must exist at save time - either already on the server, or part of the same `CKModifyRecordsOperation` batch.
+ *  The target of a parent reference must exist at save time - either already on the server, or part of the same @c CKModifyRecordsOperation batch.
  *
- *  You are encouraged to set up the `parent` relationships as part of normal record saves, even if you're not planning on sharing records at this time.
- *  This allows you to share and unshare a hierarchy of records at a later date by only modifying the "top level" record, setting or clearing its `share` reference.
+ *  You are encouraged to set up the @c parent relationships as part of normal record saves, even if you're not planning on sharing records at this time.
+ *  This allows you to share and unshare a hierarchy of records at a later date by only modifying the "top level" record, setting or clearing its @c share reference.
  */
 @property (nonatomic, copy, nullable) CKReference *parent API_AVAILABLE(macos(10.12), ios(10.0), tvos(10.0), watchos(3.0));
 
-/*! Convenience wrappers around creating a `CKReference` to a parent record. The resulting `CKReference` will have action = `CKReferenceActionNone` */
+/*! Convenience wrappers around creating a @c CKReference to a parent record. The resulting @c CKReference will have @code referenceAction = CKReferenceActionNone @endcode */
 - (void)setParentReferenceFromRecord:(nullable CKRecord *)parentRecord API_AVAILABLE(macos(10.12), ios(10.0), tvos(10.0), watchos(3.0));
 - (void)setParentReferenceFromRecordID:(nullable CKRecordID *)parentRecordID API_AVAILABLE(macos(10.12), ios(10.0), tvos(10.0), watchos(3.0));
 
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKShare.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKShare.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKShare.h	2020-07-30 18:53:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKShare.h	2020-08-13 07:53:27.000000000 -0400
@@ -13,11 +13,11 @@
 
 CK_EXTERN CKRecordType const CKRecordTypeShare API_AVAILABLE(macos(10.12), ios(10.0), tvos(10.0), watchos(3.0));
 
-/*! Predefined keys in the `CKRecordTypeShare` schema.  They're used by the out of process UI flow to send a share, and as part of the share acceptance flow.  These are optional */
+/*! Predefined keys in the @c CKRecordTypeShare schema.  They're used by the out of process UI flow to send a share, and as part of the share acceptance flow.  These are optional */
 
 /*! Value is a string.  Example for a recipe sharing app: "Pot Roast" */
 CK_EXTERN CKRecordFieldKey const CKShareTitleKey API_AVAILABLE(macos(10.12), ios(10.0), tvos(10.0), watchos(3.0));
-/*! Value is a data blob suitable to pass into `-[NSImage imageWithData:]` or `-[UIImage imageWithData:]` */
+/*! Value is a data blob suitable to pass into @code -[NSImage imageWithData:] or -[UIImage imageWithData:] @endcode */
 CK_EXTERN CKRecordFieldKey const CKShareThumbnailImageDataKey API_AVAILABLE(macos(10.12), ios(10.0), tvos(10.0), watchos(3.0));
 /*! Value is a string representing a UTI.  Example for a recipe sharing app: "com.mycompany.recipe" */
 CK_EXTERN CKRecordFieldKey const CKShareTypeKey API_AVAILABLE(macos(10.12), ios(10.0), tvos(10.0), watchos(3.0));
@@ -41,10 +41,10 @@
 
 /*! @abstract Defines what permission a user has when not explicitly added to the share.
  *
- *  @discussion Shares with `publicPermission` more permissive than `CKShareParticipantPermissionNone` can be joined by any user with access to the share's shareURL.
- *  By default, public permission is `CKShareParticipantPermissionNone`.
- *  Changing the public permission to `CKShareParticipantPermissionReadOnly` or `CKShareParticipantPermissionReadWrite` will result in all pending participants being removed.  Already-accepted participants will remain on the share.
- *  Changing the public permission to `CKShareParticipantPermissionNone` will result in all participants being removed from the share.  You may subsequently choose to call `addParticipant:` before saving the share, those participants will be added to the share.
+ *  @discussion Shares with @c publicPermission more permissive than @c CKShareParticipantPermissionNone can be joined by any user with access to the share's shareURL.
+ *  By default, public permission is @c CKShareParticipantPermissionNone.
+ *  Changing the public permission to @c CKShareParticipantPermissionReadOnly or @c CKShareParticipantPermissionReadWrite will result in all pending participants being removed.  Already-accepted participants will remain on the share.
+ *  Changing the public permission to @c CKShareParticipantPermissionNone will result in all participants being removed from the share.  You may subsequently choose to call @c addParticipant: before saving the share, those participants will be added to the share.
  */
 @property (nonatomic, assign) CKShareParticipantPermission publicPermission;
 
@@ -65,7 +65,7 @@
 @property (nonatomic, readonly, copy, nullable) CKShareParticipant *currentUserParticipant;
 
 /*! @discussion If a participant with a matching userIdentity already exists, then that existing participant's properties will be updated; no new participant will be added.
- *  In order to modify the list of participants, a share must have publicPermission set to `CKShareParticipantPermissionNone`.  That is, you cannot mix-and-match private users and public users in the same share.
+ *  In order to modify the list of participants, a share must have publicPermission set to @c CKShareParticipantPermissionNone.  That is, you cannot mix-and-match private users and public users in the same share.
  *  Only certain participant types may be added via this API
  *  @see CKShareParticipantRole
  */
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKShareParticipant.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKShareParticipant.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKShareParticipant.h	2020-07-30 18:54:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKShareParticipant.h	2020-08-13 07:35:29.000000000 -0400
@@ -50,21 +50,21 @@
 API_AVAILABLE(macos(10.12), ios(10.0), tvos(10.0), watchos(3.0))
 @interface CKShareParticipant : NSObject <NSSecureCoding, NSCopying>
 
-/*! Use `CKFetchShareParticipantsOperation` to create a `CKShareParticipant` object */
+/*! Use @c CKFetchShareParticipantsOperation to create a @c CKShareParticipant object */
 - (instancetype)init NS_UNAVAILABLE;
 + (instancetype)new NS_UNAVAILABLE;
 
 @property (nonatomic, readonly, copy) CKUserIdentity *userIdentity;
 
-/*! The default participant role is `CKShareParticipantRolePrivateUser`. */
+/*! The default participant role is @c CKShareParticipantRolePrivateUser. */
 @property (nonatomic, assign) CKShareParticipantRole role API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0), watchos(5.0));
 
-/*! The default participant type is `CKShareParticipantTypePrivateUser`. */
+/*! The default participant type is @c CKShareParticipantTypePrivateUser. */
 @property (nonatomic, assign) CKShareParticipantType type API_DEPRECATED_WITH_REPLACEMENT("role", macos(10.12, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0), watchos(3.0, 5.0));
 
 @property (nonatomic, readonly, assign) CKShareParticipantAcceptanceStatus acceptanceStatus;
 
-/*! The default permission for a new participant is `CKShareParticipantPermissionReadOnly`. */
+/*! The default permission for a new participant is @c CKShareParticipantPermissionReadOnly. */
 @property (nonatomic, assign) CKShareParticipantPermission permission;
 
 @end
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKSubscription.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKSubscription.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKSubscription.h	2020-07-30 08:15:23.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKSubscription.h	2020-08-13 07:37:15.000000000 -0400
@@ -179,18 +179,18 @@
  */
 @property (nonatomic, copy, nullable) NSArray<CKRecordFieldKey> *desiredKeys;
 
-/*! Indicates that the notification should increment the app's badge count. Default value is NO. */
+/*! Indicates that the notification should increment the app's badge count. Default value is @c NO. */
 @property (nonatomic, assign) BOOL shouldBadge API_AVAILABLE(tvos(10.0));
 
 /*! @abstract Indicates that the notification should be sent with the "content-available" flag to allow for background downloads in the application.
  *
- *  @discussion Default value is NO.
+ *  @discussion Default value is @c NO.
  */
 @property (nonatomic, assign) BOOL shouldSendContentAvailable;
 
 /*! @abstract Indicates that the notification should be sent with the "mutable-content" flag to allow a Notification Service app extension to modify or replace the push payload.
  *
- *  @discussion Default value is NO.
+ *  @discussion Default value is @c NO.
  */
 @property (nonatomic, assign) BOOL shouldSendMutableContent API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
 
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKUserIdentity.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKUserIdentity.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKUserIdentity.h	2020-07-30 18:54:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKUserIdentity.h	2020-08-13 07:35:29.000000000 -0400
@@ -13,11 +13,11 @@
 
 API_AVAILABLE(macos(10.12), ios(10.0), tvos(10.0), watchos(3.0))
 @interface CKUserIdentity : NSObject <NSSecureCoding, NSCopying>
-/*! Use `CKDiscoverUserIdentitiesOperation` or `CKFetchShareParticipantsOperation` to create a `CKUserIdentity` */
+/*! Use @c CKDiscoverUserIdentitiesOperation or @c CKFetchShareParticipantsOperation to create a @c CKUserIdentity */
 - (instancetype)init NS_UNAVAILABLE;
 + (instancetype)new NS_UNAVAILABLE;
 
-/*! This is the `lookupInfo` you passed in to `CKDiscoverUserIdentitiesOperation` or `CKFetchShareParticipantsOperation` */
+/*! This is the @c lookupInfo you passed in to @c CKDiscoverUserIdentitiesOperation or @c CKFetchShareParticipantsOperation */
 @property (nonatomic, readonly, copy, nullable) CKUserIdentityLookupInfo *lookupInfo;
 
 @property (nonatomic, readonly, copy, nullable) NSPersonNameComponents *nameComponents;
@@ -25,11 +25,11 @@
 
 /*! @abstract Link to the Contacts database.
  *
- *  @discussion Identities discovered via `CKDiscoverAllUserIdentitiesOperation` correspond to entries in the local Contacts database.  These identities will have `contactIdentifiers` filled out, which your app may use to get additional information about the contacts that were discovered.  Multiple `contactIdentifiers` may exist for a single discovered user, as multiple contacts may contain the same email addresses or phone numbers.
+ *  @discussion Identities discovered via @c CKDiscoverAllUserIdentitiesOperation correspond to entries in the local Contacts database.  These identities will have @c contactIdentifiers filled out, which your app may use to get additional information about the contacts that were discovered.  Multiple @c contactIdentifiers may exist for a single discovered user, as multiple contacts may contain the same email addresses or phone numbers.
  *
  *  @return individual, non-unified contacts.
  *
- *  @discussion To transform these identifiers into an array of unified contact identifiers, pass a `CNContact.predicateForContacts(withIdentifiers:)` predicate into `CNContactStore.unifiedContacts(matching:keysToFetch:)`
+ *  @discussion To transform these identifiers into an array of unified contact identifiers, pass a @c CNContact.predicateForContacts(withIdentifiers:) predicate into @c CNContactStore.unifiedContacts(matching:keysToFetch:)
  *
  *  @see Contacts.framework and CNContact.identifier
  */

```