#CoreData.framework
https://github.com/xamarin/xamarin-macios/pull/6896

``` diff
diff -ruN /tmp/25765-3964/CoreData.framework/Headers/NSBatchInsertRequest.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSBatchInsertRequest.h
--- /tmp/25765-3964/CoreData.framework/Headers/NSBatchInsertRequest.h	2019-07-17 15:22:57.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSBatchInsertRequest.h	2019-07-11 10:31:29.000000000 -0400
@@ -30,9 +30,6 @@
 - (instancetype)initWithEntityName:(NSString *)entityName objects:(NSArray <NSDictionary<NSString *, id> *>*)dictionaries;
 - (instancetype)initWithEntity:(NSEntityDescription *)entity objects:(NSArray <NSDictionary<NSString *, id> *>*)dictionaries;
 
-- (instancetype)initWithEntityName:(NSString *)entityName andObjects:(NSArray <NSDictionary<NSString *, id> *>*)dictionaries API_DEPRECATED("Use initWithEntityName:objects: instead", macosx(10.15,10.15),ios(13.0,13.0),tvos(13.0,13.0),watchos(6.0,6.0));
-- (instancetype)initWithEntity:(NSEntityDescription *)entity andObjects:(NSArray <NSDictionary<NSString *, id> *>*)dictionaries API_DEPRECATED("Use initWithEntity:objects: instead", macosx(10.15,10.15),ios(13.0,13.0),tvos(13.0,13.0),watchos(6.0,6.0));
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/25765-3964/CoreData.framework/Headers/NSPersistentCloudKitContainer.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentCloudKitContainer.h
--- /tmp/25765-3964/CoreData.framework/Headers/NSPersistentCloudKitContainer.h	2019-07-17 15:22:57.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentCloudKitContainer.h	2019-07-11 10:31:29.000000000 -0400
@@ -11,6 +11,22 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+typedef NS_OPTIONS(NSUInteger, NSPersistentCloudKitContainerSchemaInitializationOptions) {
+    NSPersistentCloudKitContainerSchemaInitializationOptionsNone = 0,
+    
+    /*
+     Validate the model, and generate the records, but don't actually upload them to
+     CloudKit. This option is useful for unit testing to ensure your managed object model
+     is valid for use with CloudKit.
+     */
+    NSPersistentCloudKitContainerSchemaInitializationOptionsDryRun = 1 << 1,
+    
+    /*
+     Causes the generated records to be logged to console.
+     */
+    NSPersistentCloudKitContainerSchemaInitializationOptionsPrintSchema = 1 << 2
+};
+
 /*
  NSPersistentCloudKitContainer managed one or more persistent stores that are backed by a CloudKit private database.
  
@@ -27,6 +43,23 @@
 API_AVAILABLE(macosx(10.15),ios(13.0),tvos(13.0),watchos(6.0))
 @interface NSPersistentCloudKitContainer : NSPersistentContainer
 
+/*
+ This method creates a set of representative CKRecord instances for all stores in the container
+ that use Core Data with CloudKit and uploads them to CloudKit. These records are "fully saturated"
+ in that they have a representative value set for every field Core Data might serialize for the given
+ managed object model.
+ 
+ After records are successfully uploaded the schema will be visible in the CloudKit dashboard and
+ the representative records will be deleted.
+ 
+ This method returns YES if these operations succeed, or NO and the underlying error if they fail.
+ 
+ Note: This method also validates the managed object model in use for a store, so a validation error
+ may be returned if the model is not valid for use with CloudKit.
+ */
+- (BOOL)initializeCloudKitSchemaWithOptions:(NSPersistentCloudKitContainerSchemaInitializationOptions)options
+                                      error:(NSError **)error;
+
 /**
  These methods provide access to the underlying CKRecord, or CKRecordID, backing a given NSManagedObjectID.
  */
diff -ruN /tmp/25765-3964/CoreData.framework/Headers/NSPersistentCloudKitContainerOptions.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentCloudKitContainerOptions.h
--- /tmp/25765-3964/CoreData.framework/Headers/NSPersistentCloudKitContainerOptions.h	2019-07-17 15:22:57.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentCloudKitContainerOptions.h	2019-07-11 10:31:29.000000000 -0400
@@ -16,19 +16,6 @@
 API_AVAILABLE(macosx(10.15),ios(13.0),tvos(13.0),watchos(6.0))
 @interface NSPersistentCloudKitContainerOptions : NSObject
 /**
- shouldInitializeSchema is generally only set once during development to fully materialize a CloudKit schema for a given managed object model.
- 
- This should be set when you are ready to promote your schema to the Production CloudKit environment via the CloudKit dashboard using the following method:
- 
- 1. Set shouldInitializeSchema = YES
- 2. Build and run your application so that it loads the CloudKit backed store (or stores)
- 3. Use the CloudKit Dashboard to promote the resulting schema to production
- 4. Set shouldInitializeSchema = NO
- 
- */
-@property(assign) BOOL shouldInitializeSchema;
-
-/**
  The container identifier of the CKContainer to use with a given instance of NSPersistentStoreDescription
  */
 @property(readonly, copy) NSString *containerIdentifier;

```