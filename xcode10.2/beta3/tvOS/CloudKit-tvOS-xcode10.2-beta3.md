#CloudKit.framework

``` diff
diff -ruN /Applications/Xcode102-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CloudKit.apinotes /Applications/Xcode102-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CloudKit.apinotes
--- /Applications/Xcode102-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CloudKit.apinotes	2019-01-31 00:30:16.000000000 -0500
+++ /Applications/Xcode102-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CloudKit.apinotes	2019-02-11 03:05:19.000000000 -0500
@@ -149,29 +149,12 @@
 
 - Name: CKContainer
   Methods:
-  - Selector: 'discoverAllContactUserInfosWithCompletionHandler:'
-    MethodKind: Instance
-    Availability: nonswift
-  - Selector: 'discoverUserInfoWithEmailAddress:completionHandler:'
-    MethodKind: Instance
-    Availability: nonswift
-  - Selector: 'discoverUserInfoWithUserRecordID:completionHandler:'
-    MethodKind: Instance
-    Availability: nonswift
   - Selector: "fetchAllLongLivedOperationIDsWithCompletionHandler:"
     MethodKind: Instance
     SwiftPrivate: true
   - Selector: "fetchLongLivedOperationWithID:completionHandler:"
     MethodKind: Instance
     SwiftPrivate: true
-- Name: CKDiscoverAllContactsOperation
-  Availability: nonswift
-- Name: CKDiscoverUserInfosOperation
-  Availability: nonswift
-- Name: CKDiscoveredUserInfo
-  Availability: nonswift
-- Name: CKFetchRecordChangesOperation
-  Availability: nonswift
 - Name: CKFetchRecordZoneChangesOperation
   Methods:
   - Selector: "initWithRecordZoneIDs:configurationsByRecordZoneID:"
@@ -203,38 +186,12 @@
     SwiftPrivate: true
 - Name: CKOperationConfiguration
   SwiftName: CKOperation.Configuration
-- Name: CKQueryNotification
-  Properties:
-  - Name: isPublicDatabase
-    Availability: nonswift
 - Name: CKShareMetadata
   SwiftName: CKShare.Metadata
 - Name: CKSubscription
-  Methods:
-  - Selector: "initWithCoder:"
-    MethodKind: Instance
-    Availability: nonswift
-  - Selector: "initWithRecordType:predicate:options:"
-    MethodKind: Instance
-    Availability: nonswift
-  - Selector: "initWithRecordType:predicate:subscriptionID:options:"
-    MethodKind: Instance
-    Availability: nonswift
-  - Selector: "initWithZoneID:options:"
-    MethodKind: Instance
-    Availability: nonswift
-  - Selector: "initWithZoneID:subscriptionID:options:"
-    MethodKind: Instance
-    Availability: nonswift
   Properties:
   - Name: recordType
     SwiftPrivate: true
-  - Name: predicate
-    Availability: nonswift
-  - Name: subscriptionOptions
-    Availability: nonswift
-  - Name: zoneID
-    Availability: nonswift
   - Name: subscriptionID
     SwiftPrivate: true
 - Name: CKOperation
@@ -294,8 +251,6 @@
   SwiftName: __CKRecordObjCValue
 
 Globals:
-- Name: CKOwnerDefaultName
-  Availability: nonswift
 - Name: CKQueryOperationMaximumResults
   SwiftName: CKQueryOperation.maximumResults
 - Name: CKRecordTypeUserRecord
@@ -361,8 +316,6 @@
   SwiftName: CKSubscription.SubscriptionType
 - Name: CKQuerySubscriptionOptions
   SwiftName: CKQuerySubscription.Options
-- Name: CKSubscriptionOptions
-  Availability: nonswift
 
 SwiftVersions:
 - Version: 4.2
@@ -489,15 +442,6 @@
 
   - Name: CKContainer
     Methods:
-    - Selector: 'discoverAllContactUserInfosWithCompletionHandler:'
-      MethodKind: Instance
-      Availability: available
-    - Selector: 'discoverUserInfoWithEmailAddress:completionHandler:'
-      MethodKind: Instance
-      Availability: available
-    - Selector: 'discoverUserInfoWithUserRecordID:completionHandler:'
-      MethodKind: Instance
-      Availability: available
     - Selector: "fetchAllLongLivedOperationIDsWithCompletionHandler:"
       MethodKind: Instance
       SwiftPrivate: false
@@ -516,14 +460,6 @@
     - Name: modifySubscriptionsCompletionBlock
       SwiftPrivate: false
 
-  - Name: CKDiscoverAllContactsOperation
-    Availability: available
-  - Name: CKDiscoverUserInfosOperation
-    Availability: available
-  - Name: CKDiscoveredUserInfo
-    Availability: available
-  - Name: CKFetchRecordChangesOperation
-    Availability: available
   - Name: CKFetchRecordZoneChangesOperation
     Methods:
     - Selector: "initWithRecordZoneIDs:configurationsByRecordZoneID:"
@@ -544,38 +480,12 @@
       Availability: available
   - Name: CKOperationConfiguration
     SwiftName: CKOperationConfiguration
-  - Name: CKQueryNotification
-    Properties:
-    - Name: isPublicDatabase
-      Availability: available
   - Name: CKShareMetadata
     SwiftName: CKShareMetadata
   - Name: CKSubscription
-    Methods:
-    - Selector: "initWithCoder:"
-      MethodKind: Instance
-      Availability: available
-    - Selector: "initWithRecordType:predicate:options:"
-      MethodKind: Instance
-      Availability: available
-    - Selector: "initWithRecordType:predicate:subscriptionID:options:"
-      MethodKind: Instance
-      Availability: available
-    - Selector: "initWithZoneID:options:"
-      MethodKind: Instance
-      Availability: available
-    - Selector: "initWithZoneID:subscriptionID:options:"
-      MethodKind: Instance
-      Availability: available
     Properties:
     - Name: recordType
       SwiftPrivate: false
-    - Name: predicate
-      Availability: available
-    - Name: subscriptionOptions
-      Availability: available
-    - Name: zoneID
-      Availability: available
     - Name: subscriptionID
       SwiftPrivate: false
   - Name: CKOperation
@@ -633,8 +543,6 @@
     SwiftName: CKRecordValue
 
   Globals:
-  - Name: CKOwnerDefaultName
-    Availability: available
   - Name: CKQueryOperationMaximumResults
     SwiftName: CKQueryOperationMaximumResults
 
@@ -673,8 +581,6 @@
     SwiftName: CKSubscriptionType
   - Name: CKQuerySubscriptionOptions
     SwiftName: CKQuerySubscriptionOptions
-  - Name: CKSubscriptionOptions
-    Availability: available
 
 
 - Version: 3

```