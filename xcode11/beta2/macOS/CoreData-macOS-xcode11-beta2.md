#CoreData.framework

``` diff
diff -ruN /tmp/62023-8627/CoreData.framework/Headers/NSPersistentStoreCoordinator.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentStoreCoordinator.h
--- /tmp/62023-8627/CoreData.framework/Headers/NSPersistentStoreCoordinator.h	2019-06-17 14:07:48.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentStoreCoordinator.h	2019-06-10 21:42:50.000000000 -0400
@@ -22,6 +22,7 @@
 @class NSPersistentStore;
 @class NSPersistentStoreRequest;
 @class NSPersistentStoreDescription;
+@class NSPersistentHistoryToken;
 
 // Persistent store types supported by Core Data:
 COREDATA_EXTERN NSString * const NSSQLiteStoreType API_AVAILABLE(macosx(10.4),ios(3.0));
@@ -281,6 +282,9 @@
 /* synchronously performs the block on the coordinator's queue.  May safely be called reentrantly. Encapsulates an autorelease pool. */
 - (void)performBlockAndWait:(void (NS_NOESCAPE ^)(void))block  API_AVAILABLE(macosx(10.10),ios(8.0));
 
+/* Constructs a combined NSPersistentHistoryToken given an array of persistent stores. If stores is nil or an empty array, the NSPersistentHistoryToken will be constructed with all of the persistent stores in the coordinator. */
+- (nullable NSPersistentHistoryToken *)currentPersistentHistoryTokenFromStores:(nullable NSArray*)stores API_AVAILABLE(macosx(10.14),ios(12.0),tvos(12.0),watchos(5.0));
+
  /*
   *   DEPRECATED
   */

```