#CoreData.framework
https://github.com/xamarin/xamarin-macios/pull/6896

``` diff
diff -ruN /tmp/92554-22398/CoreData.framework/Headers/CoreData.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreData.framework/Headers/CoreData.h
--- /tmp/92554-22398/CoreData.framework/Headers/CoreData.h	2019-07-02 15:16:21.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreData.framework/Headers/CoreData.h	2019-06-28 09:41:16.000000000 -0400
@@ -46,6 +46,7 @@
 #import <CoreData/NSSaveChangesRequest.h>
 #import <CoreData/NSBatchUpdateRequest.h>
 #import <CoreData/NSBatchDeleteRequest.h>
+#import <CoreData/NSBatchInsertRequest.h>
 
 #import <CoreData/NSMergePolicy.h>
 
diff -ruN /tmp/92554-22398/CoreData.framework/Headers/NSBatchInsertRequest.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSBatchInsertRequest.h
--- /tmp/92554-22398/CoreData.framework/Headers/NSBatchInsertRequest.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSBatchInsertRequest.h	2019-06-28 09:41:17.000000000 -0400
@@ -0,0 +1,38 @@
+/*
+    NSBatchInsertRequest.h
+    Core Data
+    Copyright (c) 2004-2019, Apple Inc.
+    All rights reserved.
+*/
+
+#import <CoreData/NSPersistentStoreRequest.h>
+#import <CoreData/NSPersistentStoreResult.h>
+
+@class NSManagedObject;
+@class NSEntityDescription;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.15),ios(13.0),tvos(13.0),watchos(6.0))
+@interface NSBatchInsertRequest : NSPersistentStoreRequest {
+}
+
+@property (copy, readonly) NSString *entityName;
+@property (strong, nullable, readonly) NSEntityDescription *entity;
+@property (copy, nullable) NSArray <NSDictionary<NSString *, id> *> *objectsToInsert;
+
+// The type of result that should be returned from this request. Defaults to NSBatchInsertRequestResultTypeStatusOnly
+@property NSBatchInsertRequestResultType resultType;
+
++ (instancetype)batchInsertRequestWithEntityName:(NSString *)entityName objects:(NSArray <NSDictionary<NSString *, id> *>*)dictionaries;
+
+- (instancetype)init NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithEntityName:(NSString *)entityName objects:(NSArray <NSDictionary<NSString *, id> *>*)dictionaries;
+- (instancetype)initWithEntity:(NSEntityDescription *)entity objects:(NSArray <NSDictionary<NSString *, id> *>*)dictionaries;
+
+- (instancetype)initWithEntityName:(NSString *)entityName andObjects:(NSArray <NSDictionary<NSString *, id> *>*)dictionaries API_DEPRECATED("Use initWithEntityName:objects: instead", macosx(10.15,10.15),ios(13.0,13.0),tvos(13.0,13.0),watchos(6.0,6.0));
+- (instancetype)initWithEntity:(NSEntityDescription *)entity andObjects:(NSArray <NSDictionary<NSString *, id> *>*)dictionaries API_DEPRECATED("Use initWithEntity:objects: instead", macosx(10.15,10.15),ios(13.0,13.0),tvos(13.0,13.0),watchos(6.0,6.0));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /tmp/92554-22398/CoreData.framework/Headers/NSEntityDescription.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSEntityDescription.h
--- /tmp/92554-22398/CoreData.framework/Headers/NSEntityDescription.h	2019-07-02 15:16:21.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSEntityDescription.h	2019-06-28 09:39:13.000000000 -0400
@@ -68,7 +68,6 @@
  */
 @property (copy) NSArray <NSFetchIndexDescription *>*indexes API_AVAILABLE(macosx(10.13),ios(11.0),tvos(11.0),watchos(4.0));
 
-
 /* Returns/sets uniqueness constraints for the entity. A uniqueness constraint is a set of one or more attributes whose value must be unique over the set of instances of that entity.
 
     Sets an array of arrays, each of which contains one or more NSAttributeDescription or NSString instances (strings must be the names of attributes on the entity) on which the constraint is registered.
@@ -77,7 +76,6 @@
     Discussion: uniqueness constraint violations can be computationally expensive to handle. It is highly suggested that there be only one uniqueness constraint per entity hierarchy,
     although subentites may extend a sueprentity's constraint.
 */
-                                                                                                                                                                      
 @property (strong)NSArray<NSArray<id> *> *uniquenessConstraints API_AVAILABLE(macosx(10.11),ios(9.0));
 
 /*  Getter returns an array of arrays of NSPropertyDescription objects describing the components of the indexes.
diff -ruN /tmp/92554-22398/CoreData.framework/Headers/NSFetchedResultsController.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSFetchedResultsController.h
--- /tmp/92554-22398/CoreData.framework/Headers/NSFetchedResultsController.h	2019-07-02 15:16:21.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSFetchedResultsController.h	2019-06-28 06:31:13.000000000 -0400
@@ -196,7 +196,7 @@
 /* Called when the contents of the fetched results controller change.
  * If this method is implemented, no other delegate methods will be invoked.
  */
-- (void)controller:(NSFetchedResultsController *)controller didChangeContentWithSnapshot:(NSDiffableDataSourceSnapshot<NSManagedObjectID *, NSString *> *)snapshot API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0));
+- (void)controller:(NSFetchedResultsController *)controller didChangeContentWithSnapshot:(NSDiffableDataSourceSnapshot<NSString *, NSManagedObjectID *> *)snapshot API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0));
 
 #pragma mark -
 #pragma mark ***** Difference Based Content Change Reporting *****
diff -ruN /tmp/92554-22398/CoreData.framework/Headers/NSPersistentStoreRequest.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentStoreRequest.h
--- /tmp/92554-22398/CoreData.framework/Headers/NSPersistentStoreRequest.h	2019-07-02 15:16:21.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentStoreRequest.h	2019-06-28 09:41:17.000000000 -0400
@@ -14,6 +14,7 @@
 typedef NS_ENUM(NSUInteger, NSPersistentStoreRequestType) {
     NSFetchRequestType = 1,
     NSSaveRequestType,
+    NSBatchInsertRequestType API_AVAILABLE(macosx(10.15),ios(13.0),tvos(13.0),watchos(6.0)) = 5,
     NSBatchUpdateRequestType API_AVAILABLE(macosx(10.10), ios(8.0)) = 6,
     NSBatchDeleteRequestType API_AVAILABLE(macosx(10.11), ios(9.0)) = 7
 };
diff -ruN /tmp/92554-22398/CoreData.framework/Headers/NSPersistentStoreResult.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentStoreResult.h
--- /tmp/92554-22398/CoreData.framework/Headers/NSPersistentStoreResult.h	2019-07-02 15:16:21.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentStoreResult.h	2019-06-28 09:41:17.000000000 -0400
@@ -18,6 +18,12 @@
 @class NSAsynchronousFetchResult;
 @class NSAsynchronousFetchRequest;
 
+typedef NS_ENUM(NSUInteger, NSBatchInsertRequestResultType) {
+    NSBatchInsertRequestResultTypeStatusOnly = 0x0,            // Return a status boolean
+    NSBatchInsertRequestResultTypeObjectIDs = 0x1,             // Return the object IDs of the rows that were inserted/updated
+    NSBatchInsertRequestResultTypeCount = 0x2                  // Return the number of rows that were inserted/updated
+} API_AVAILABLE(macosx(10.15),ios(13.0),tvos(13.0),watchos(6.0));
+
 typedef NS_ENUM(NSUInteger, NSBatchUpdateRequestResultType) {
     NSStatusOnlyResultType = 0x0,            // Return a status boolean
     NSUpdatedObjectIDsResultType = 0x1,      // Return the object IDs of the rows that were updated
@@ -68,6 +74,17 @@
 
 @end
 
+// The result returned when executing an NSBatchInsertRequest
+API_AVAILABLE(macosx(10.15),ios(13.0),tvos(13.0),watchos(6.0))
+@interface NSBatchInsertResult : NSPersistentStoreResult {
+}
+
+// Return the result. See NSBatchInsertRequestResultType for options
+@property (nullable, strong, readonly) id result;
+@property (readonly) NSBatchInsertRequestResultType resultType;
+
+@end
+
 // The result returned when executing an NSBatchUpdateRequest
 API_AVAILABLE(macosx(10.10),ios(8.0))
 @interface NSBatchUpdateResult : NSPersistentStoreResult {

```