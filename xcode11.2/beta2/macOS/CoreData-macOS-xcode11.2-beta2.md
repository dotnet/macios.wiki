#CoreData.framework

``` diff
diff -ruN /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSCoreDataCoreSpotlightDelegate.h /Applications/Xcode112-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSCoreDataCoreSpotlightDelegate.h
--- /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSCoreDataCoreSpotlightDelegate.h	2019-08-19 20:58:52.000000000 -0400
+++ /Applications/Xcode112-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSCoreDataCoreSpotlightDelegate.h	2019-09-30 21:55:49.000000000 -0400
@@ -24,16 +24,15 @@
 @interface NSCoreDataCoreSpotlightDelegate : NSObject {
 }
 
-/* CoreSpotlight domain identifer; default nil */
+/* CoreSpotlight domain identifer; default is the store's identifier */
 - (NSString *)domainIdentifier;
 
-/* CoreSpotlight index name; default is the store's identifier */
+/* CoreSpotlight index name; default nil */
 - (nullable NSString *)indexName;
 
 - (instancetype)initForStoreWithDescription:(NSPersistentStoreDescription *)description  model:(NSManagedObjectModel *)model NS_DESIGNATED_INITIALIZER;
 
-/* Create the searchable attributes for the managed object. Override to return nil if you don't
- want the object in the index for some reason.
+/* Create the searchable attributes for the managed object. Override to return nil if you do not want the object included in the index.
  */
 - (nullable CSSearchableItemAttributeSet *)attributeSetForObject:(NSManagedObject*)object;
 

```