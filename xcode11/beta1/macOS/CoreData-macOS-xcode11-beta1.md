#CoreData.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/CoreData.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/CoreData.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/CoreData.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/CoreData.h	2019-05-24 22:53:06.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     CoreData.h
     Core Data
-    Copyright (c) 2004-2018, Apple Inc.
+    Copyright (c) 2004-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -11,6 +11,7 @@
 #import <CoreData/CoreDataErrors.h>
 
 #import <CoreData/NSAttributeDescription.h>
+#import <CoreData/NSDerivedAttributeDescription.h>
 #import <CoreData/NSEntityDescription.h>
 #import <CoreData/NSFetchedPropertyDescription.h>
 #import <CoreData/NSPropertyDescription.h>
@@ -59,5 +60,7 @@
 #import <CoreData/NSPersistentHistoryChangeRequest.h>
 #import <CoreData/NSPersistentHistoryToken.h>
 #import <CoreData/NSPersistentHistoryTransaction.h>
+#import <CoreData/NSPersistentCloudKitContainer.h>
+#import <CoreData/NSPersistentCloudKitContainerOptions.h>
 
 #import <CoreData/NSCoreDataCoreSpotlightDelegate.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/CoreDataDefines.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/CoreDataDefines.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/CoreDataDefines.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/CoreDataDefines.h	2019-05-24 22:53:06.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     CoreDataDefines.h
     Core Data
-    Copyright (c) 2004-2018, Apple Inc.
+    Copyright (c) 2004-2019, Apple Inc.
     All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/CoreDataErrors.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/CoreDataErrors.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/CoreDataErrors.h	2018-10-16 01:39:07.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/CoreDataErrors.h	2019-06-02 01:40:22.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     CoreDataErrors.h
     Core Data
-    Copyright (c) 2004-2018, Apple Inc.
+    Copyright (c) 2004-2019, Apple Inc.
     All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSAtomicStore.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSAtomicStore.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSAtomicStore.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSAtomicStore.h	2019-05-24 22:53:06.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSAtomicStore.h
     Core Data
-    Copyright (c) 2004-2018, Apple Inc.
+    Copyright (c) 2004-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -23,15 +23,6 @@
 
 API_AVAILABLE(macosx(10.5),ios(3.0))
 @interface NSAtomicStore : NSPersistentStore {
-#if (!__OBJC2__)
-	@private
-    NSMutableDictionary *_nodeCache;
-    NSMutableDictionary *_entityCache;
-    NSMutableDictionary *_storeMetadata;
-    NSInteger _nextReference;
-	void *_reserved4;
-	void *_reserved5;
-#endif
 }
 
 // API method that may be overriden by subclasses for custom initialization
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSAtomicStoreCacheNode.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSAtomicStoreCacheNode.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSAtomicStoreCacheNode.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSAtomicStoreCacheNode.h	2019-05-24 22:53:07.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSAtomicStoreCacheNode.h
     Core Data
-    Copyright (c) 2004-2018, Apple Inc.
+    Copyright (c) 2004-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -20,13 +20,6 @@
 
 API_AVAILABLE(macosx(10.5),ios(3.0))
 @interface NSAtomicStoreCacheNode : NSObject {
-#if (!__OBJC2__)
-    @private
-    NSManagedObjectID *_objectID;
-    uintptr_t __versionNumber;
-	NSMutableDictionary *_propertyCache;
-	void *_reserved1;
-#endif
 }
 
 /* The designated initializer for the cache node. */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSAttributeDescription.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSAttributeDescription.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSAttributeDescription.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSAttributeDescription.h	2019-05-24 22:53:06.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSAttributeDescription.h
     Core Data
-    Copyright (c) 2004-2018, Apple Inc.
+    Copyright (c) 2004-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -36,21 +36,6 @@
 // Attributes represent individual values like strings, numbers, dates, etc.
 API_AVAILABLE(macosx(10.4),ios(3.0))
 @interface NSAttributeDescription : NSPropertyDescription {
-#if (!__OBJC2__)
-@private
-	Class _attributeValueClass;
-	NSString *_valueTransformerName;
-    NSAttributeType _type;
-    NSString *_attributeValueClassName;
-    struct __attributeDescriptionFlags {
-		unsigned int _hasMaxValueInExtraIvars:1;
-		unsigned int _hasMinValueInExtraIvars:1;
-		unsigned int _storeBinaryDataExternally:1;
-        unsigned int _isTriggerBacked:1;
-        unsigned int _reservedAttributeDescription:28;
-    } _attributeDescriptionFlags;
-    id _defaultValue;
-#endif
 }
 
 // NSUndefinedAttributeType is valid for transient properties - Core Data will still track the property as an id value and register undo/redo actions, etc. NSUndefinedAttributeType is illegal for non-transient properties.
@@ -68,6 +53,9 @@
 
 @property () BOOL allowsExternalBinaryDataStorage API_AVAILABLE(macosx(10.7),ios(5.0));
 
+/* Indicates if the value of the attribute should be captured on delete when Persistent History is enabled */
+@property () BOOL preservesValueInHistoryOnDeletion API_AVAILABLE(macosx(10.15),ios(13.0),tvos(13.0),watchos(6.0));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSBatchDeleteRequest.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSBatchDeleteRequest.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSBatchDeleteRequest.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSBatchDeleteRequest.h	2019-05-24 22:53:06.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSBatchDeleteRequest.h
     Core Data
-    Copyright (c) 2015-2018, Apple Inc.
+    Copyright (c) 2015-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -25,12 +25,6 @@
 //  delete rules (for example, minimum relationship counts).
 API_AVAILABLE(macosx(10.11),ios(9.0))
 @interface NSBatchDeleteRequest : NSPersistentStoreRequest {
-#if (!__OBJC2__)
-    @private
-    NSBatchDeleteRequestResultType _resultType;
-    NSFetchRequest *_deleteTarget;
-    intptr_t _flags;
-#endif
 }
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSBatchUpdateRequest.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSBatchUpdateRequest.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSBatchUpdateRequest.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSBatchUpdateRequest.h	2019-05-24 22:53:06.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSBatchUpdateRequest.h
     Core Data
-    Copyright (c) 2004-2018, Apple Inc.
+    Copyright (c) 2004-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -22,19 +22,6 @@
 //  the underlying store do not violate any validation rules specified in the model.
 API_AVAILABLE(macosx(10.10),ios(8.0))
 @interface NSBatchUpdateRequest : NSPersistentStoreRequest {
-#if (!__OBJC2__)
-    @private
-    id _entity;
-    NSPredicate *_predicate;
-    struct _requestFlags {
-        unsigned int includesSubentities:1;
-        unsigned int resultType:2;
-        unsigned int entityIsName:1;
-        unsigned int secureOperation:1;
-        unsigned int _RESERVED:27;
-    } _flags;
-    NSDictionary *_columnsToUpdate;
-#endif
 }
 
 + (instancetype)batchUpdateRequestWithEntityName:(NSString*)entityName;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSCoreDataCoreSpotlightDelegate.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSCoreDataCoreSpotlightDelegate.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSCoreDataCoreSpotlightDelegate.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSCoreDataCoreSpotlightDelegate.h	2019-05-24 22:53:06.000000000 -0400
@@ -1,13 +1,13 @@
 /*
     NSCoreDataCoreSpotlightDelegate.h
     Core Data
-    Copyright (c) 2017-2018, Apple Inc.
+    Copyright (c) 2017-2019, Apple Inc.
     All rights reserved.
 */
 
-
 #import <Foundation/NSArray.h>
 
+
 @class NSManagedObjectContext;
 @class NSPersistentStoreDescription;
 @class NSManagedObjectModel;
@@ -22,20 +22,14 @@
  */
 API_AVAILABLE(macosx(10.13),ios(11.0)) API_UNAVAILABLE(tvos,watchos)
 @interface NSCoreDataCoreSpotlightDelegate : NSObject {
-#if !__OBJC2__
-@private
-    NSManagedObjectContext *_context;
-    NSString *_domainIdentifier;
-    NSString *_indexName;
-#endif
 }
 
 /* CoreSpotlight domain identifer; default nil */
 - (NSString *)domainIdentifier;
+
 /* CoreSpotlight index name; default is the store's identifier */
 - (nullable NSString *)indexName;
 
-
 - (instancetype)initForStoreWithDescription:(NSPersistentStoreDescription *)description  model:(NSManagedObjectModel *)model NS_DESIGNATED_INITIALIZER;
 
 /* Create the searchable attributes for the managed object. Override to return nil if you don't
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSDerivedAttributeDescription.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSDerivedAttributeDescription.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSDerivedAttributeDescription.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSDerivedAttributeDescription.h	2019-05-24 22:53:06.000000000 -0400
@@ -0,0 +1,43 @@
+/*
+    NSDerivedAttributeDescription.h
+    Core Data
+    Copyright (c) 2018-2019, Apple Inc.
+    All rights reserved.
+*/
+
+#import <Foundation/NSObject.h>
+#import <CoreData/NSAttributeDescription.h>
+
+@class NSExpression;
+@class NSPredicate;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/* Class that describes an attribute whose value should be derived from one or more
+ other properties and how that derivation should be done.
+ This is primarily intended to optimize fetch performance. Some use cases:
+ * creating a derived 'searchName' attribute that reflects a 'name' attribute with
+ case and diacritics stripped for more efficient comparisons during fetching
+ * creating a 'relationshipCount' attribute reflecting the number of objects in
+ a relationship and so avoid having to do a join during fetching
+ 
+ IMPORTANT: Derived attributes will be recomputed during save, so unsaved changes
+ will not be reflected in a managed object's property until after a save+refresh. */
+
+API_AVAILABLE(macosx(10.15),ios(13.0),tvos(13.0),watchos(6.0))
+@interface NSDerivedAttributeDescription : NSAttributeDescription
+
+/* Instance of NSExpression that will be used to generate the derived data.
+ When using derived attributes in an SQL store, this expression should be
+ * a keypath expression (including @operation components)
+ * a function expression using one of the predefined functions defined
+ in NSExpression.h
+ Any keypaths used in the expression must be accessible from the entity on which
+ the derived attribute is specified.
+ If a store is added to a coordinator whose model contains derived attributes of
+ a type not supported by the store, the add will fail and an NSError will be returned. */
+@property (strong, nullable) NSExpression *derivationExpression;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSEntityDescription.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSEntityDescription.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSEntityDescription.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSEntityDescription.h	2019-05-24 22:53:07.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSEntityDescription.h
     Core Data
-    Copyright (c) 2004-2018, Apple Inc.
+    Copyright (c) 2004-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -24,44 +24,6 @@
 // Entities describe the "types" of objects available.
 API_AVAILABLE(macosx(10.4),ios(3.0))
 @interface NSEntityDescription : NSObject <NSCoding, NSCopying, NSFastEnumeration> {
-#if (!__OBJC2__)
-@private
-	int32_t  _cd_rc;
-	id _snapshotClass;
-	NSString *_versionHashModifier;
-	NSData *_versionHash;
-    NSManagedObjectModel *_model;
-    NSString *_classNameForEntity;
-    Class _instanceClass;
-    NSString *_name;
-    NSEntityDescription *_rootentity;
-    NSEntityDescription *_superentity;
-    NSMutableDictionary *_subentities;
-    NSMutableDictionary *_properties;
-    id _propertyMapping;
-    __strong NSRange *_propertyRanges;
-    struct __entityDescriptionFlags {
-        unsigned int _isAbstract:1;
-        unsigned int _shouldValidateOnSave:1;
-        unsigned int _isImmutable:1;
-        unsigned int _isFlattened:1;
-        unsigned int _skipValidation:1;
-        unsigned int _hasPropertiesIndexedBySpotlight:1;
-        unsigned int _hasPropertiesStoredInTruthFile:1;
-        unsigned int _rangesAreInDataBlob:1; 
-		unsigned int _hasAttributesWithExternalDataReferences:1;
-        unsigned int _hasNonstandardPrimitiveProperties:2;
-        unsigned int _hasUniqueProperties:1;
-        unsigned int _validationUniqueProperties:1;
-        unsigned int _hasAttributesWithFileBackedFutures:1;
-        unsigned int _reservedEntityDescription:19;
-    } _entityDescriptionFlags;
-    __strong void *_extraIvars;
-    NSMutableDictionary *_userInfo;
-    id _flattenedSubentities;
-    id** _kvcPropertyAccessors;
-    long _modelsReferenceIDForEntity;
-#endif
 }
 
 + (nullable NSEntityDescription *)entityForName:(NSString *)entityName inManagedObjectContext:(NSManagedObjectContext *)context;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSEntityMapping.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSEntityMapping.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSEntityMapping.h	2018-10-16 01:39:35.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSEntityMapping.h	2019-05-24 22:53:06.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSEntityMapping.h
     Core Data
-    Copyright (c) 2004-2018, Apple Inc.
+    Copyright (c) 2004-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -28,29 +28,6 @@
 
 API_AVAILABLE(macosx(10.5),ios(3.0))
 @interface NSEntityMapping : NSObject {
-#if (!__OBJC2__)
-@private
-    void *_reserved;
-    void *_reserved1;
-    NSDictionary *_mappingsByName;
-    NSString *_name;
-    NSEntityMappingType _mappingType;
-    NSString *_sourceEntityName;
-    NSData *_sourceEntityVersionHash;
-    NSString *_destinationEntityName;
-    NSData *_destinationEntityVersionHash;
-    NSExpression *_sourceExpression;
-    NSDictionary *_userInfo;
-    NSString *_entityMigrationPolicyClassName;
-    NSMutableArray *_attributeMappings;
-    NSMutableArray *_relationshipMappings;
-
-    struct __entityMappingFlags {
-        unsigned int _isInUse:1;
-        unsigned int _changeIsConstraintOnly:1;
-        unsigned int _reservedEntityMapping:30;
-    } _entityMappingFlags;
-#endif
 }
 
 /* Returns/sets the name of the mapping. The name is used only as a means of distinguishing mappings in a model.  If not specified, defaults to the string composed by the source entity name followed by the destination entity name (ex. SourceName->DestinationName)
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSEntityMigrationPolicy.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSEntityMigrationPolicy.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSEntityMigrationPolicy.h	2018-10-16 01:39:35.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSEntityMigrationPolicy.h	2019-05-31 03:58:35.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSEntityMigrationPolicy.h
     Core Data
-    Copyright (c) 2004-2018, Apple Inc.
+    Copyright (c) 2004-2019, Apple Inc.
     All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSExpressionDescription.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSExpressionDescription.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSExpressionDescription.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSExpressionDescription.h	2019-05-24 22:53:06.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSExpressionDescription.h
     Core Data
-    Copyright (c) 2004-2018, Apple Inc.
+    Copyright (c) 2004-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -19,20 +19,6 @@
    max(attribute). NSExpressionDescriptions cannot be set as properties on NSEntityDescription. */
 API_AVAILABLE(macosx(10.6),ios(3.0))
 @interface NSExpressionDescription : NSPropertyDescription {
-#if (!__OBJC2__)
-	@private
-	id _reservedtype1_1;
-	id _reservedtype1_2;
-    NSAttributeType _reservedtype1_3;
-    id _reservedtype1_4;
-    NSUInteger _reservedtype1_5;
-    id _reservedtype1_6;
-	void *_reservedtype2_1;
-	void *_reservedtype2_2;
-	void *_reservedtype2_3;
-	NSExpression *_expression;
-	NSAttributeType _expressionResultType;
-#endif
 }
 
 @property (nullable, strong) NSExpression *expression;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSFetchIndexDescription.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSFetchIndexDescription.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSFetchIndexDescription.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSFetchIndexDescription.h	2019-05-24 22:53:06.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSFetchIndexDescription.h
     Core Data
-    Copyright (c) 2017-2018, Apple Inc.
+    Copyright (c) 2017-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -16,13 +16,6 @@
 
 API_AVAILABLE(macosx(10.13),ios(11.0),tvos(11.0),watchos(4.0))
 @interface NSFetchIndexDescription : NSObject <NSCoding> {
-#if (!__OBJC2__)
-@private
-    NSString *_name;
-    NSArray<NSFetchIndexElementDescription*> *_elements;
-    NSEntityDescription *_entity;
-    NSPredicate *_partialIndexPredicate;
-#endif
 }
 
 - (instancetype)initWithName:(NSString*)name elements:(nullable NSArray <NSFetchIndexElementDescription *>*)elements;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSFetchIndexElementDescription.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSFetchIndexElementDescription.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSFetchIndexElementDescription.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSFetchIndexElementDescription.h	2019-05-24 22:53:07.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSFetchIndexElementDescription.h
     Core Data
-    Copyright (c) 2017-2018, Apple Inc.
+    Copyright (c) 2017-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -21,19 +21,6 @@
 
 API_AVAILABLE(macosx(10.13),ios(11.0),tvos(11.0),watchos(4.0))
 @interface NSFetchIndexElementDescription : NSObject <NSCoding> {
-#if (!__OBJC2__)
-@private
-    NSPropertyDescription *_property;
-    NSString *_propertyName;
-    NSFetchIndexElementType _collationType;
-    NSFetchIndexDescription *_indexDescription;
-    struct __indexElementDescriptionFlags {
-        unsigned int _ascending:1;
-        unsigned int _propertyIsRetained:1;
-        unsigned int _unique:1;
-        unsigned int _reservedEntityDescription:29;
-    } _indexElementDescriptionFlags;
-#endif
 }
 
 - (instancetype)initWithProperty:(NSPropertyDescription*)property collationType:(NSFetchIndexElementType)collationType;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSFetchRequest.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSFetchRequest.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSFetchRequest.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSFetchRequest.h	2019-05-31 04:00:07.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSFetchRequest.h
     Core Data
-    Copyright (c) 2004-2018, Apple Inc.
+    Copyright (c) 2004-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -45,33 +45,6 @@
 
 API_AVAILABLE(macosx(10.4),ios(3.0))
 @interface NSFetchRequest<__covariant ResultType:id<NSFetchRequestResult>> : NSPersistentStoreRequest <NSCoding> {
-#if (!__OBJC2__)
-@private
-	NSArray *_groupByProperties;
-	NSPredicate *_havingPredicate;
-    id* _additionalPrivateIvars;
-	NSArray *_valuesToFetch;
-    NSEntityDescription *_entity;
-    NSPredicate *_predicate;
-    NSArray *_sortDescriptors;
-    NSUInteger _batchSize;
-    unsigned long _fetchLimit;
-    NSArray *_relationshipKeyPathsForPrefetching;
-    struct _fetchRequestFlags {
-        unsigned int distinctValuesOnly:1;
-        unsigned int includesSubentities:1;
-        unsigned int includesPropertyValues:1;
-        unsigned int resultType:3;
-        unsigned int returnsObjectsAsFaults:1;
-        unsigned int excludePendingChanges:1;
-        unsigned int isInUse:1;
-        unsigned int entityIsName:1;
-        unsigned int refreshesRefetched:1;
-        unsigned int propertiesValidated:1;
-        unsigned int disableCaching:1;
-        unsigned int _RESERVED:19;
-    } _flags;
-#endif
 }
 
 + (instancetype)fetchRequestWithEntityName:(NSString*)entityName API_AVAILABLE(macosx(10.7),ios(4.0));
@@ -156,12 +129,6 @@
 
 API_AVAILABLE(macosx(10.10),ios(8.0))
 @interface NSAsynchronousFetchRequest<ResultType:id<NSFetchRequestResult>> : NSPersistentStoreRequest {
-#if (!__OBJC2__)
-@private
-    NSFetchRequest* _fetchRequest;
-    id _requestCompletionBlock;
-    NSInteger _estimatedResultCount;
-#endif
 }
 @property (strong, readonly) NSFetchRequest<ResultType> * fetchRequest;
 @property (nullable, strong, readonly) NSPersistentStoreAsynchronousFetchResultCompletionBlock completionBlock;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSFetchRequestExpression.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSFetchRequestExpression.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSFetchRequestExpression.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSFetchRequestExpression.h	2019-05-24 22:53:06.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSFetchRequestExpression.h
     Core Data
-    Copyright (c) 2004-2018, Apple Inc.
+    Copyright (c) 2004-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -15,19 +15,6 @@
 
 API_AVAILABLE(macosx(10.5),ios(3.0))
 @interface NSFetchRequestExpression : NSExpression {
-#if (!__OBJC2__)
-@private
-    void* _reserved1;
-    void* _reserved2;
-    void* _reserved3;
-    void* _reserved4;
-    NSExpression* _fetchRequest;
-    NSExpression* _managedObjectContext;
-    struct _fetchExpressionFlags {
-        unsigned int isCountOnly:1;
-        unsigned int _RESERVED:31;
-    } _flags;
-#endif
 }
 
 /* Returns an expression which will evaluate to the result of executing a fetch request on a context.  The first argument must be an expression which evaluates to an NSFetchRequest *, and the second must be an expression which evaluates to an NSManagedObjectContext *.  If the desired result is simply the count for the request, the "countOnly" argument should be YES.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSFetchedPropertyDescription.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSFetchedPropertyDescription.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSFetchedPropertyDescription.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSFetchedPropertyDescription.h	2019-05-24 22:53:06.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSFetchedPropertyDescription.h
     Core Data
-    Copyright (c) 2004-2018, Apple Inc.
+    Copyright (c) 2004-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -15,13 +15,6 @@
 // Fetched properties allow to specify related objects through a "weakly" resolved property, so there is no actual join necessary.
 API_AVAILABLE(macosx(10.4),ios(3.0))
 @interface NSFetchedPropertyDescription : NSPropertyDescription {
-#if (!__OBJC2__)
-@private
-	void *_reserved5;
-	void *_reserved6;
-    NSFetchRequest *_fetchRequest;
-    NSString *_lazyFetchRequestEntityName;
-#endif
 }
 
 // As part of the predicate for a fetched property, you can use the two variables $FETCH_SOURCE (which is the managed object fetching the property) and $FETCHED_PROPERTY (which is the NSFetchedPropertyDescription instance).
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSFetchedResultsController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSFetchedResultsController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSFetchedResultsController.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSFetchedResultsController.h	2019-06-01 16:40:32.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSFetchedResultsController.h
     Core Data
-    Copyright (c) 2009-2018, Apple Inc.
+    Copyright (c) 2009-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -41,6 +41,7 @@
 #import <Foundation/NSSet.h>
 #import <Foundation/NSError.h>
 #import <Foundation/NSIndexPath.h>
+#import <Foundation/NSOrderedCollectionDifference.h>
 #import <CoreData/NSManagedObjectContext.h>
 #import <CoreData/NSManagedObject.h>
 #import <CoreData/NSFetchRequest.h>
@@ -50,39 +51,10 @@
 @protocol NSFetchedResultsControllerDelegate;
 @protocol NSFetchedResultsSectionInfo;
 
+@class NSDiffableDataSourceSnapshot<ItemIdentifierType, SectionIdentifierType>;
+
 API_AVAILABLE(macosx(10.12),ios(3.0))
-@interface NSFetchedResultsController<ResultType:id<NSFetchRequestResult>> : NSObject {
-#if (!__OBJC2__)
-@private
-	NSFetchRequest *_fetchRequest;
-	NSManagedObjectContext *_managedObjectContext;
-	NSString *_sectionNameKeyPath;
-	NSString *_sectionNameKey;
-	NSString *_cacheName;
-	void	  *_cache;
-	struct _fetchResultsControllerFlags {
-	  unsigned int _sendObjectChangeNotifications:1;
-	  unsigned int _sendSectionChangeNotifications:1;
-	  unsigned int _sendDidChangeContentNotifications:1;
-	  unsigned int _sendWillChangeContentNotifications:1;
-	  unsigned int _sendSectionIndexTitleForSectionName:1;
-	  unsigned int _changedResultsSinceLastSave:1;
-	  unsigned int _hasMutableFetchedResults:1;
-	  unsigned int _hasBatchedArrayResults:1;
-	  unsigned int _hasSections:1;
-	  unsigned int _usesNonpersistedProperties:1;
-	  unsigned int _includesSubentities:1;
-	  unsigned int _reservedFlags:21;
-	} _flags;
-	id _delegate;
-	id _sortKeys;
-	id _fetchedObjects;
-	id _sections;
-	id _sectionsByName;
-	id _sectionIndexTitles;
-	id _sectionIndexTitlesSections;
-#endif
-}
+@interface NSFetchedResultsController<ResultType:id<NSFetchRequestResult>> : NSObject
 
 /* ========================================================*/
 /* ========================= INITIALIZERS ====================*/
@@ -207,15 +179,40 @@
 @end // NSFetchedResultsSectionInfo
 
 
+typedef NS_ENUM(NSUInteger, NSFetchedResultsChangeType) {
+    NSFetchedResultsChangeInsert = 1,
+    NSFetchedResultsChangeDelete = 2,
+    NSFetchedResultsChangeMove = 3,
+    NSFetchedResultsChangeUpdate = 4
+} API_AVAILABLE(macosx(10.12), ios(3.0));
+
 
 @protocol NSFetchedResultsControllerDelegate <NSObject>
+@optional
 
-typedef NS_ENUM(NSUInteger, NSFetchedResultsChangeType) {
-	NSFetchedResultsChangeInsert = 1,
-	NSFetchedResultsChangeDelete = 2,
-	NSFetchedResultsChangeMove = 3,
-	NSFetchedResultsChangeUpdate = 4
-} API_AVAILABLE(macosx(10.12), ios(3.0));
+#pragma mark -
+#pragma mark ***** Snapshot Based Content Change Reporting *****
+
+/* Called when the contents of the fetched results controller change.
+ * If this method is implemented, no other delegate methods will be invoked.
+ */
+- (void)controller:(NSFetchedResultsController *)controller didChangeContentWithSnapshot:(NSDiffableDataSourceSnapshot<NSManagedObjectID *, NSString *> *)snapshot API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0));
+
+#pragma mark -
+#pragma mark ***** Difference Based Content Change Reporting *****
+
+/* Called when the contents of the fetched results controller change.
+ * If this method is implemented and the controller is configured with
+ * sectionNameKeyPath = nil, no other delegate methods will be invoked.
+ *
+ * This method is only invoked if the controller's `sectionNameKeyPath`
+ * property is nil and `controller:didChangeContentWithSnapshot:` is not
+ * implemented.
+ */
+- (void)controller:(NSFetchedResultsController *)controller didChangeContentWithDifference:(NSOrderedCollectionDifference<NSManagedObjectID *> *)diff API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0));
+
+#pragma mark -
+#pragma mark ***** Legacy Content Change Reporting *****
 
 /* Notifies the delegate that a fetched object has been changed due to an add, remove, move, or update. Enables NSFetchedResultsController change tracking.
 	controller - controller instance that noticed the change on its fetched objects
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSIncrementalStore.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSIncrementalStore.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSIncrementalStore.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSIncrementalStore.h	2019-06-02 01:40:23.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSIncrementalStore.h
     Core Data
-    Copyright (c) 2004-2018, Apple Inc.
+    Copyright (c) 2004-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -23,13 +23,6 @@
 // data incrementally, allowing for the management of large and/or shared datasets.
 API_AVAILABLE(macosx(10.7),ios(5.0))
 @interface NSIncrementalStore : NSPersistentStore {
-#if (!__OBJC2__)
-@private
-	NSDictionary *_storeMetadata;
-	uint64_t _lastIdentifier;
-	void* _reserveda;
-	void* _reservedb;
-#endif
 }
 
 // CoreData expects loadMetadata: to validate that the URL used to create the store is usable
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSIncrementalStoreNode.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSIncrementalStoreNode.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSIncrementalStoreNode.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSIncrementalStoreNode.h	2019-05-24 22:53:06.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSIncrementalStoreNode.h
     Core Data
-    Copyright (c) 2004-2018, Apple Inc.
+    Copyright (c) 2004-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -15,13 +15,6 @@
 // Provides the basic unit of external data that the Core Data stack interacts with.
 API_AVAILABLE(macosx(10.7),ios(5.0))
 @interface NSIncrementalStoreNode : NSObject {
-#if (!__OBJC2__)
-@private
-    NSManagedObjectID *_objectID;
-    uint64_t _versionNumber;
-	id _propertyCache;
-	void *_reserved1;
-#endif
 }
 
 // Returns an object initialized with the following values
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSManagedObject.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSManagedObject.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSManagedObject.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSManagedObject.h	2019-05-24 22:53:06.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSManagedObject.h
     Core Data
-    Copyright (c) 2004-2018, Apple Inc.
+    Copyright (c) 2004-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -29,20 +29,6 @@
 
 API_AVAILABLE(macosx(10.4),ios(3.0)) NS_REQUIRES_PROPERTY_DEFINITIONS
 @interface NSManagedObject : NSObject {
-#if (!__OBJC2__)
-@private
-    int32_t             _cd_rc;
-    uintptr_t           _cd_stateFlags;
-    id                  _cd_rawData;
-    id                  _cd_entity;
-    NSManagedObjectContext* _cd_managedObjectContext;
-    NSManagedObjectID*  _cd_objectID;
-    uintptr_t           _cd_extraFlags;
-    id                  _cd_observationInfo;
-    void*               _cd_extras;
-    uintptr_t           _cd_lockingInfo;
-    id                  _cd_queueReference;
-#endif
 }
 
 /*  Distinguish between changes that should and should not dirty the object for any key unknown to Core Data.  10.5 & earlier default to NO.  10.6 and later default to YES. */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSManagedObjectContext.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSManagedObjectContext.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSManagedObjectContext.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSManagedObjectContext.h	2019-06-01 16:43:01.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSManagedObjectContext.h
     Core Data
-    Copyright (c) 2004-2018, Apple Inc.
+    Copyright (c) 2004-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -70,70 +70,6 @@
 
 API_AVAILABLE(macosx(10.4),ios(3.0))
 @interface NSManagedObjectContext : NSObject <NSCoding, NSLocking> {
-#if (!__OBJC2__)
-@private
-  volatile id _queueOwner;
-  void *_dispatchQueue;
-  void* _reserved1;
-  int32_t _spinLock;
-  id _parentObjectStore;
-  struct _managedObjectContextFlags {
-      unsigned int _registeredForCallback:1;
-      unsigned int _propagatesDeletesAtEndOfEvent:1;
-      unsigned int _exhaustiveValidation:1;
-      unsigned int _processingChanges:1;
-      unsigned int _useCommittedSnapshot:1;
-      unsigned int _registeredUndoTransactionID:1;
-      unsigned int _retainsAllRegisteredObjects:1;
-      unsigned int _savingInProgress:1;
-      unsigned int _wasDisposed:1;
-      unsigned int _unprocessedChangesPending:1;
-      unsigned int _isDirty:1;
-      unsigned int _ignoreUndoCheckpoints:1;
-	  unsigned int _propagatingDeletes:1;
-	  unsigned int _isNSEditorEditing:1;
-      unsigned int _isMainThreadBlessed:1;
-      unsigned int _isImportContext:1;
-      unsigned int _preflightSaveInProgress:1;
-      unsigned int _disableDiscardEditing:1;
-      unsigned int _isParentStoreContext:1;
-      unsigned int _postSaveNotifications:1;
-      unsigned int _isMerging:1;
-      unsigned int _concurrencyType:1;
-      unsigned int _deleteInaccessible:1;
-      unsigned int _priority:2;
-      unsigned int _autoMerge:1;
-      unsigned int _isXPCServerContext:1;
-      unsigned int _pushSecureDelete:1;
-      unsigned int _refreshAfterSave:1;
-      unsigned int _allowAncillary:1;
-      unsigned int _reservedFlags:2;
-  } _flags;
-  NSMutableSet *_unprocessedChanges;
-  NSMutableSet *_unprocessedDeletes;
-  NSMutableSet *_unprocessedInserts;
-  NSMutableSet *_insertedObjects;
-  NSMutableSet *_deletedObjects;
-  NSMutableSet *_changedObjects;
-  NSMutableSet *_lockedObjects;
-  NSMutableSet *_refreshedObjects;
-  id _infoByGID;
-  id* _cachedObsInfoByEntity;
-  short _undoTransactionID;
-  id _lock;
-  long _lockCount;
-  long _objectStoreLockCount;
-  NSTimeInterval _fetchTimestamp;
-  intptr_t _referenceCallbackRegistration;
-  id _referenceQueue;
-  id _reserved3;
-  id _reserved4;
-  int32_t _cd_rc;
-  int32_t _ignoreChangeNotification;
-  id _reserved6;
-  NSString* _contextLabel;
-  id* _additionalPrivateIvars;
-#endif
 }
 
 + (instancetype)new API_DEPRECATED( "Use -initWithConcurrencyType: instead", macosx(10.4,10.11), ios(3.0,9.0));
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSManagedObjectID.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSManagedObjectID.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSManagedObjectID.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSManagedObjectID.h	2019-05-24 22:53:07.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSManagedObjectID.h
     Core Data
-    Copyright (c) 2004-2018, Apple Inc.
+    Copyright (c) 2004-2019, Apple Inc.
     All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSManagedObjectModel.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSManagedObjectModel.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSManagedObjectModel.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSManagedObjectModel.h	2019-06-02 01:40:23.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSManagedObjectModel.h
     Core Data
-    Copyright (c) 2004-2018, Apple Inc.
+    Copyright (c) 2004-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -19,24 +19,6 @@
 // Models describe object graphs to be managed. Models (and their entities/properties/fetch request templates) are editable until they are used by a persistent store coordinator, allowing developers to create/modify them dynamically. However, once a model is being used, it MUST NOT be changed. When the persistent store coordinator first fetches data using a model, it will become uneditable. Any attempt to mutate a model or any of its subobjects after that point will cause an exception to be thrown. If you need to modify a model that is in use, create a copy, modify the copy, and then discard the objects with the old model.
 API_AVAILABLE(macosx(10.4),ios(3.0))
 @interface NSManagedObjectModel : NSObject <NSCoding, NSCopying, NSFastEnumeration> {
-#if (!__OBJC2__)
-@private
-	id _dataForOptimization;
-	id *_optimizationHints;
-    id *_additionalPrivateIvars;
-    NSMutableDictionary *_entities;
-    NSMutableDictionary *_configurations;
-    NSMutableDictionary *_fetchRequestTemplates;
-	NSSet *_versionIdentifiers;
-    struct __managedObjectModelFlags {
-        unsigned int _isInUse:1;
-        unsigned int _isImmutable:1;
-        unsigned int _isOptimizedForEncoding:1;
-        unsigned int _hasEntityWithConstraints:1;
-        unsigned int _skipUserInfoTombstones:1;
-        unsigned int _reservedEntityDescription:27;
-    } _managedObjectModelFlags;
-#endif
 }
 
 + (nullable NSManagedObjectModel *)mergedModelFromBundles:(nullable NSArray<NSBundle *> *)bundles;  // looks up all models in the specified bundles and merges them; if nil is specified as argument, uses the main bundle
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSMappingModel.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSMappingModel.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSMappingModel.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSMappingModel.h	2019-05-24 22:53:07.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSMappingModel.h
     Core Data
-    Copyright (c) 2004-2018, Apple Inc.
+    Copyright (c) 2004-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -17,18 +17,6 @@
 
 API_AVAILABLE(macosx(10.5),ios(3.0))
 @interface NSMappingModel: NSObject {
-#if (!__OBJC2__)
-    @private
-    void *_reserved;
-    void *_reserved1;
-    void *_reserved2;
-    NSMutableArray *_entityMappings;
-    NSMutableDictionary *_entityMappingsByName;
-    struct __modelMappingFlags {
-        unsigned int _isInUse:1;
-        unsigned int _reservedModelMapping:31;
-    } _modelMappingFlags;
-#endif
 }
 
 /* Returns the mapping model to translate data from the source to the destination model.  This method is a companion to the mergedModelFromBundles: methods;  in this case, the framework uses the version information from the models to locate the appropriate mapping model in the available bundles.  If the mapping model for the models cannot be found, this method returns nil. 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSMergePolicy.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSMergePolicy.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSMergePolicy.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSMergePolicy.h	2019-06-02 01:38:31.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSMergePolicy.h
     Core Data
-    Copyright (c) 2004-2018, Apple Inc.
+    Copyright (c) 2004-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -41,15 +41,6 @@
 
 API_AVAILABLE(macosx(10.7),ios(5.0))
 @interface NSMergeConflict : NSObject {
-#if (!__OBJC2__)
-@private
-    id _source;
-    id _snapshot1;
-    id _snapshot2;
-    id _snapshot3;
-    NSUInteger _newVersion;
-    NSUInteger _oldVersion;
-#endif
 }
 
 @property (readonly, retain) NSManagedObject* sourceObject;
@@ -86,15 +77,6 @@
  */
 API_AVAILABLE(macosx(10.11),ios(9.0))
 @interface NSConstraintConflict : NSObject {
-#if (!__OBJC2__)
-@private
-    NSArray *_constraint;
-    NSManagedObject *_databaseObject;
-    NSDictionary *_databaseSnapshot;
-    NSDictionary *_conflictedValues;
-    NSArray *_conflictingObjects;
-    NSArray *_conflictingSnapshots;
-#endif
 }
 
 @property (readonly, copy) NSArray <NSString *> *constraint; // The constraint which has been violated.
@@ -124,12 +106,6 @@
 
 API_AVAILABLE(macosx(10.7),ios(5.0))
 @interface NSMergePolicy : NSObject {
-#if (!__OBJC2__)
-@private
-    NSUInteger _type;
-    void* _reserved2;
-    void* _reserved3;
-#endif
 }
 
 @property (class, readonly, strong) NSMergePolicy *errorMergePolicy API_AVAILABLE(macosx(10.12),ios(10.0),tvos(10.0),watchos(3.0));
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSMigrationManager.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSMigrationManager.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSMigrationManager.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSMigrationManager.h	2019-05-31 04:00:07.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSMigrationManager.h
     Core Data
-    Copyright (c) 2004-2018, Apple Inc.
+    Copyright (c) 2004-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -21,29 +21,6 @@
 
 API_AVAILABLE(macosx(10.5),ios(3.0))
 @interface NSMigrationManager : NSObject {
-#if (!__OBJC2__)
-    @private
-    NSManagedObjectModel *_sourceModel;
-    NSDictionary *_sourceEntitiesByVersionHash;
-    NSManagedObjectModel *_destinationModel;
-    NSDictionary *_destinationEntitiesByVersionHash;
-    NSMappingModel *_mappingModel;
-    NSManagedObjectContext *_sourceManagedObjectContext;
-    NSManagedObjectContext *_destinationManagedObjectContext;
-    NSMigrationContext *_migrationContext;
-    NSDictionary *_userInfo;
-    struct _migrationManagerFlags {
-        unsigned int _migrationWasCancelled:1;
-        unsigned int _usesStoreSpecificMigrationManager:1;
-        unsigned int _migrationWasInPlace:1;
-        unsigned int _reservedMigrationManager:29;
-    } _migrationManagerFlags;
-	NSError *_migrationCancellationError;
-	id _reserved1;
-	id _reserved2;
-	id _reserved3;
-	id _reserved4;
-#endif
 }
 
 /* Creates a migration manager instance with the corresponding source and destination models.  (All validation of the arguments is performed during migrateStoreFromURL:toURL:)  As with the NSPersistentStoreCoordinator, once models are added to the migration manager they are immutable and cannot be altered.*/
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentCloudKitContainer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentCloudKitContainer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentCloudKitContainer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentCloudKitContainer.h	2019-05-24 22:53:06.000000000 -0400
@@ -0,0 +1,41 @@
+/*
+    NSPersistentCloudKitContainer.h
+    Core Data
+    Copyright (c) 2018-2019, Apple Inc.
+    All rights reserved.
+*/
+
+
+
+#import <CoreData/NSPersistentContainer.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*
+ NSPersistentCloudKitContainer managed one or more persistent stores that are backed by a CloudKit private database.
+ 
+ By default, NSPersistentContainer contains a single store description which, if not customized otherwise, is assigned
+ to the first CloudKit container identifier in an application's entitlements.
+ 
+ Instances of NSPersistentCloudKitContainerOptions can be used to customize this behavior or create additional instances of
+ NSPersistentStoreDescription backed by different containers.
+ 
+ As NSPersistentCloudKitContainer is a subclass of NSPersistentContainer, it can manage both CloudKit backed and non-cloud stores.
+ */
+@class CKRecord;
+@class CKRecordID;
+API_AVAILABLE(macosx(10.15),ios(13.0),tvos(13.0),watchos(6.0))
+@interface NSPersistentCloudKitContainer : NSPersistentContainer
+
+/**
+ These methods provide access to the underlying CKRecord, or CKRecordID, backing a given NSManagedObjectID.
+ */
+- (nullable CKRecord *)recordForManagedObjectID:(NSManagedObjectID *)managedObjectID;
+- (NSDictionary<NSManagedObjectID *, CKRecord *> *)recordsForManagedObjectIDs:(NSArray<NSManagedObjectID *> *)managedObjectIDs;
+- (nullable CKRecordID *)recordIDForManagedObjectID:(NSManagedObjectID *)managedObjectID;
+- (NSDictionary<NSManagedObjectID *, CKRecordID *> *)recordIDsForManagedObjectIDs:(NSArray<NSManagedObjectID *> *)managedObjectIDs;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentCloudKitContainerOptions.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentCloudKitContainerOptions.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentCloudKitContainerOptions.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentCloudKitContainerOptions.h	2019-05-24 22:53:07.000000000 -0400
@@ -0,0 +1,42 @@
+/*
+    NSPersistentCloudKitContainerOptions.h
+    Core Data
+    Copyright (c) 2018-2019, Apple Inc.
+    All rights reserved.
+*/
+
+#import <Foundation/NSArray.h>
+
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ NSPersistentCloudKitContainerOptions provides customization of how NSPersistentCloudKitContainer aligns a given instance of NSPersistentStoreDescription with a CloudKit database.
+ */
+API_AVAILABLE(macosx(10.15),ios(13.0),tvos(13.0),watchos(6.0))
+@interface NSPersistentCloudKitContainerOptions : NSObject
+/**
+ shouldInitializeSchema is generally only set once during development to fully materialize a CloudKit schema for a given managed object model.
+ 
+ This should be set when you are ready to promote your schema to the Production CloudKit environment via the CloudKit dashboard using the following method:
+ 
+ 1. Set shouldInitializeSchema = YES
+ 2. Build and run your application so that it loads the CloudKit backed store (or stores)
+ 3. Use the CloudKit Dashboard to promote the resulting schema to production
+ 4. Set shouldInitializeSchema = NO
+ 
+ */
+@property(assign) BOOL shouldInitializeSchema;
+
+/**
+ The container identifier of the CKContainer to use with a given instance of NSPersistentStoreDescription
+ */
+@property(readonly, copy) NSString *containerIdentifier;
+
+- (instancetype)init NS_UNAVAILABLE;
+- (instancetype)initWithContainerIdentifier:(NSString *)containerIdentifier NS_DESIGNATED_INITIALIZER;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentContainer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentContainer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentContainer.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentContainer.h	2019-05-24 22:53:06.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSPersistentContainer.h
     Core Data
-    Copyright (c) 2016-2018, Apple Inc.
+    Copyright (c) 2016-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -20,13 +20,6 @@
 // An instance of NSPersistentContainer includes all objects needed to represent a functioning Core Data stack, and provides convenience methods and properties for common patterns.
 API_AVAILABLE(macosx(10.12),ios(10.0),tvos(10.0),watchos(3.0))
 @interface NSPersistentContainer : NSObject {
-#if (!__OBJC2__)
-@private
-    id _name;
-    NSManagedObjectContext *_viewContext;
-    id _storeCoordinator;
-    id _storeDescriptions;
-#endif
 }
 
 + (instancetype)persistentContainerWithName:(NSString *)name;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentHistoryChange.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentHistoryChange.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentHistoryChange.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentHistoryChange.h	2019-05-24 22:53:06.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSPersistentHistoryChange.h
     Core Data
-    Copyright (c) 2016-2018, Apple Inc.
+    Copyright (c) 2016-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -14,7 +14,9 @@
 @class NSPersistentHistoryTransaction;
 @class NSManagedObjectID;
 @class NSPropertyDescription;
-
+@class NSEntityDescription;
+@class NSFetchRequest;
+@class NSManagedObjectContext;
 
 typedef NS_ENUM (NSInteger, NSPersistentHistoryChangeType) {
     NSPersistentHistoryChangeTypeInsert,
@@ -25,6 +27,11 @@
 API_AVAILABLE(macosx(10.13),ios(11.0),tvos(11.0),watchos(4.0))
 @interface NSPersistentHistoryChange : NSObject <NSCopying>
 
++ (nullable NSEntityDescription *)entityDescriptionWithContext:(NSManagedObjectContext *)context API_AVAILABLE(macosx(10.15),ios(13.0),tvos(13.0),watchos(6.0));
+
+@property (class,nullable,readonly) NSEntityDescription *entityDescription API_AVAILABLE(macosx(10.15),ios(13.0),tvos(13.0),watchos(6.0));
+@property (class,nullable,readonly) NSFetchRequest *fetchRequest API_AVAILABLE(macosx(10.15),ios(13.0),tvos(13.0),watchos(6.0));
+
 @property (readonly) int64_t changeID;
 @property (readonly,copy) NSManagedObjectID *changedObjectID;
 @property (readonly) NSPersistentHistoryChangeType changeType;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentHistoryChangeRequest.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentHistoryChangeRequest.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentHistoryChangeRequest.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentHistoryChangeRequest.h	2019-05-24 22:53:07.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSPersistentHistoryChangeRequest.h
     Core Data
-    Copyright (c) 2014-2018, Apple Inc.
+    Copyright (c) 2014-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -17,26 +17,12 @@
 
 API_AVAILABLE(macosx(10.13),ios(11.0),tvos(11.0),watchos(4.0))
 @interface NSPersistentHistoryChangeRequest : NSPersistentStoreRequest {
-#if (!__OBJC2__)
-@private
-    NSPersistentHistoryToken *_token;
-    NSPersistentHistoryResultType _resultType;
-    NSArray *_transactionIDs;
-    NSNumber *_transactionNumber;
-    struct __persistentHistoryChangeRequestDescriptionFlags {
-        unsigned int _useQueryGenerationToken:1;
-        unsigned int _deleteHistoryRequest:1;
-        unsigned int _fetchTransactionForToken:1;
-        unsigned int _reservedPersistentHistoryChangeRequestDescription:29;
-    } _persistentHistoryChangeRequestDescriptionFlags;
-
-    id* _additionalPrivateIvars;
-#endif
 }
 
 + (nonnull instancetype)fetchHistoryAfterDate:(NSDate *)date;
 + (nonnull instancetype)fetchHistoryAfterToken:(nullable NSPersistentHistoryToken *)token;
 + (nonnull instancetype)fetchHistoryAfterTransaction:(nullable NSPersistentHistoryTransaction *)transaction;
++ (nonnull instancetype)fetchHistoryWithFetchRequest:(NSFetchRequest *)fetchRequest API_AVAILABLE(macosx(10.15),ios(13.0),tvos(13.0),watchos(6.0));
 
 + (nonnull instancetype)deleteHistoryBeforeDate:(NSDate *)date;
 + (nonnull instancetype)deleteHistoryBeforeToken:(nullable NSPersistentHistoryToken *)token;
@@ -45,6 +31,7 @@
 // The type of result that should be returned from this request. Defaults to NSPersistentHistoryResultTypeTransactionsAndChanges
 @property NSPersistentHistoryResultType resultType;
 @property (nullable,readonly,strong) NSPersistentHistoryToken *token;
+@property (nullable,nonatomic,strong) NSFetchRequest *fetchRequest API_AVAILABLE(macosx(10.15),ios(13.0),tvos(13.0),watchos(6.0));
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentHistoryToken.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentHistoryToken.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentHistoryToken.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentHistoryToken.h	2019-05-24 22:53:06.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSPersistentHistoryToken.h
     Core Data
-    Copyright (c) 2017-2018, Apple Inc.
+    Copyright (c) 2017-2019, Apple Inc.
     All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentHistoryTransaction.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentHistoryTransaction.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentHistoryTransaction.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentHistoryTransaction.h	2019-05-24 22:53:06.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSPersistentHistoryTransaction.h
     Core Data
-    Copyright (c) 2016-2018, Apple Inc.
+    Copyright (c) 2016-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -13,10 +13,18 @@
 @class NSNotification;
 @class NSPersistentHistoryToken;
 @class NSPersistentHistoryChange;
+@class NSEntityDescription;
+@class NSFetchRequest;
+@class NSManagedObjectConext;
 
 API_AVAILABLE(macosx(10.13),ios(11.0),tvos(11.0),watchos(4.0))
 @interface NSPersistentHistoryTransaction : NSObject <NSCopying>
 
++ (nullable NSEntityDescription *)entityDescriptionWithContext:(NSManagedObjectContext *)context API_AVAILABLE(macosx(10.15),ios(13.0),tvos(13.0),watchos(6.0));
+
+@property (class,nullable,readonly) NSEntityDescription *entityDescription API_AVAILABLE(macosx(10.15),ios(13.0),tvos(13.0),watchos(6.0));
+@property (class,nullable,readonly) NSFetchRequest *fetchRequest API_AVAILABLE(macosx(10.15),ios(13.0),tvos(13.0),watchos(6.0));
+
 @property (readonly,copy) NSDate *timestamp;
 @property (nullable,readonly,copy) NSArray<NSPersistentHistoryChange *>*changes;
 @property (readonly) int64_t transactionNumber;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentStore.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentStore.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentStore.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentStore.h	2019-05-24 22:53:07.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSPersistentStore.h
     Core Data
-    Copyright (c) 2004-2018, Apple Inc.
+    Copyright (c) 2004-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -25,27 +25,6 @@
 
 API_AVAILABLE(macosx(10.5),ios(3.0))
 @interface NSPersistentStore : NSObject {
-#if (!__OBJC2__)
-    @private
-    NSPersistentStoreCoordinator *_coordinator;
-    NSString *_configurationName;
-    NSURL *_url;
-    NSDictionary *_options;
-    id* _oidFactories;
-    id _defaultFaultHandler;
-    struct _objectStoreFlags {
-        unsigned int isReadOnly:1;
-        unsigned int cleanOnRemove:1;
-        unsigned int isMDDirty:1;
-        unsigned int _RESERVED:29;
-    } _flags;
-	void *_temporaryIDClass;
-	id _coreSpotlightDelegate;
-    int32_t _reserved32_1;
-#if __LP64__
-    int32_t _reserved32_2;
-#endif
-#endif
 }
 
 /* Get metadata from the persistent store at url. Must be overriden by subclasses.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentStoreCoordinator.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentStoreCoordinator.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentStoreCoordinator.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentStoreCoordinator.h	2019-05-24 22:53:06.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSPersistentStoreCoordinator.h
     Core Data
-    Copyright (c) 2004-2018, Apple Inc.
+    Copyright (c) 2004-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -173,25 +173,22 @@
  */
 COREDATA_EXTERN NSString * const NSBinaryStoreInsecureDecodingCompatibilityOption API_AVAILABLE(macosx(10.13),ios(11.0),tvos(11.0),watchos(4.0));
 
+/* When NSPersistentStoreRemoteChangeNotificationPostOptionKey is set to YES, a NSPersistentStoreRemoteChangeNotification is posted for every
+ write to the store, this includes writes that are done by other processes
+ */
+COREDATA_EXTERN NSString * const NSPersistentStoreRemoteChangeNotificationPostOptionKey API_AVAILABLE(macosx(10.15),ios(13.0),tvos(13.0),watchos(6.0));
+
+/* NSPersistentStoreRemoteChangeNotification is posted for all cross process writes to the store
+ The payload is the store UUID (NSStoreUUIDKey), store URL (NSPersistentStoreURLKey), and NSPersistentHistoryToken for the transaction (if NSPersistentHistoryTrackingKey was also set)
+ */
+COREDATA_EXTERN NSString * const NSPersistentStoreRemoteChangeNotification API_AVAILABLE(macosx(10.14),ios(12.0),tvos(12.0),watchos(5.0));
+
+/* Keys found in the UserInfo for a NSPersistentStoreRemoteChangeNotification */
+COREDATA_EXTERN NSString * const NSPersistentStoreURLKey API_AVAILABLE(macosx(10.14),ios(12.0),tvos(12.0),watchos(5.0));
+COREDATA_EXTERN NSString * const NSPersistentHistoryTokenKey API_AVAILABLE(macosx(10.14),ios(12.0),tvos(12.0),watchos(5.0));
+
 API_AVAILABLE(macosx(10.4),ios(3.0))
 @interface NSPersistentStoreCoordinator : NSObject <NSLocking> {
-#if (!__OBJC2__)
-@private
-    volatile id _queueOwner;
-    void *_dispatchQueue;
-    struct _persistentStoreCoordinatorFlags {
-        unsigned int _isRegistered:1;
-        unsigned int _canUseDirectDispatch:1;
-        unsigned int _reservedFlags:30;
-    } _flags;
-#ifdef __LP64__
-	uint32_t _reserved32;
-#endif
-    long _miniLock;
-    id *_additionalPrivateIvars;
-    NSManagedObjectModel *_managedObjectModel;
-    NSArray *_persistentStores;
-#endif
 }
 
 - (instancetype)initWithManagedObjectModel:(NSManagedObjectModel *)model NS_DESIGNATED_INITIALIZER;
@@ -243,7 +240,7 @@
 
 /* Registers the specified NSPersistentStore subclass for the specified store type string.  This method must be invoked before a custom subclass of NSPersistentStore can be loaded into a persistent store coordinator.  Passing nil for the store class argument will unregister the specified store type.
 */
-+ (void)registerStoreClass:(Class _Nullable)storeClass forStoreType:(NSString *)storeType API_AVAILABLE(macosx(10.5),ios(3.0));
++ (void)registerStoreClass:(nullable Class)storeClass forStoreType:(NSString *)storeType API_AVAILABLE(macosx(10.5),ios(3.0));
 
 /* Allows to access the metadata stored in a persistent store without warming up a CoreData stack; the guaranteed keys in this dictionary are NSStoreTypeKey and NSStoreUUIDKey. If storeType is nil, Core Data will guess which store class should be used to get/set the store file's metadata. 
  */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentStoreDescription.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentStoreDescription.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentStoreDescription.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentStoreDescription.h	2019-05-24 22:53:06.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSPersistentStoreDescription.h
     Core Data
-    Copyright (c) 2016-2018, Apple Inc.
+    Copyright (c) 2016-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -16,13 +16,6 @@
 // An instance of NSPersistentStoreDescription encapsulates all information needed to describe a persistent store.
 API_AVAILABLE(macosx(10.12),ios(10.0),tvos(10.0),watchos(3.0))
 @interface NSPersistentStoreDescription : NSObject <NSCopying> {
-#if (!__OBJC2__)
-@private
-    id _type;
-    id _configuration;
-    id _url;
-    id _options;
-#endif
 }
 
 + (instancetype)persistentStoreDescriptionWithURL:(NSURL *)URL;
@@ -51,4 +44,13 @@
 
 @end
 
+@class NSPersistentCloudKitContainerOptions;
+@interface NSPersistentStoreDescription (NSPersistentCloudKitContainerAdditions)
+/**
+ Use this property to apply customized instances of NSPersistentCloudKitContainerOptions to
+ a store description you wish to use with CloudKit.
+ */
+@property(strong, nullable) NSPersistentCloudKitContainerOptions *cloudKitContainerOptions API_AVAILABLE(macosx(10.15),ios(13.0),tvos(13.0),watchos(6.0));
+@end
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentStoreRequest.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentStoreRequest.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentStoreRequest.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentStoreRequest.h	2019-05-24 22:53:06.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSPersistentStoreRequest.h
     Core Data
-    Copyright (c) 2004-2018, Apple Inc.
+    Copyright (c) 2004-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -20,10 +20,6 @@
 
 API_AVAILABLE(macosx(10.7),ios(5.0))
 @interface NSPersistentStoreRequest : NSObject <NSCopying> {
-#if (!__OBJC2__)
-	@private
-	NSArray *_affectedStores;
-#endif
 }
 
 // Stores this request should be sent to.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentStoreResult.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentStoreResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentStoreResult.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentStoreResult.h	2019-05-24 22:53:07.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSPersistentStoreResult.h
     Core Data
-    Copyright (c) 2004-2018, Apple Inc.
+    Copyright (c) 2004-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -49,14 +49,6 @@
 
 API_AVAILABLE(macosx(10.10),ios(8.0))
 @interface NSPersistentStoreAsynchronousResult : NSPersistentStoreResult {
-#if (!__OBJC2__)
-@private
-    NSProgress* _requestProgress;
-    NSError* _requestError;
-    NSManagedObjectContext* _requestContext;
-    id _requestCompletionBlock;
-    int32_t _flags;
-#endif
 }
 
 @property (strong, readonly) NSManagedObjectContext* managedObjectContext;
@@ -69,12 +61,6 @@
 
 API_AVAILABLE(macosx(10.10),ios(8.0))
 @interface NSAsynchronousFetchResult<ResultType:id<NSFetchRequestResult>> : NSPersistentStoreAsynchronousResult {
-#if (!__OBJC2__)
-@private
-    NSAsynchronousFetchRequest* _fetchRequest;
-    NSArray* _finalResult;
-    id _intermediateResultCallback;
-#endif
 }
 
 @property (strong, readonly) NSAsynchronousFetchRequest<ResultType> * fetchRequest;
@@ -85,11 +71,6 @@
 // The result returned when executing an NSBatchUpdateRequest
 API_AVAILABLE(macosx(10.10),ios(8.0))
 @interface NSBatchUpdateResult : NSPersistentStoreResult {
-#if (!__OBJC2__)
-@private
-    id _aggregatedResult;
-    NSBatchUpdateRequestResultType _resultType;
-#endif
 }
 
 // Return the result. See NSBatchUpdateRequestResultType for options
@@ -102,11 +83,6 @@
 // The result returned when executing an NSBatchDeleteRequest
 API_AVAILABLE(macosx(10.11),ios(9.0))
 @interface NSBatchDeleteResult : NSPersistentStoreResult {
-#if (!__OBJC2__)
-@private
-    id _aggregatedResult;
-    NSBatchDeleteRequestResultType _resultType;
-#endif
 }
 
 // Return the result. See NSBatchDeleteRequestResultType for options
@@ -119,11 +95,6 @@
 // The result returned when executing an NSPersistentHistoryChangeRequest
 API_AVAILABLE(macosx(10.13),ios(11.0),tvos(11.0),watchos(4.0))
 @interface NSPersistentHistoryResult : NSPersistentStoreResult {
-#if (!__OBJC2__)
-@private
-    id _aggregatedResult;
-    NSPersistentHistoryResultType _resultType;
-#endif
 }
 
 // Return the result. See NSPersistentHistoryResultType for options
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPropertyDescription.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPropertyDescription.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPropertyDescription.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPropertyDescription.h	2019-05-24 22:53:06.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSPropertyDescription.h
     Core Data
-    Copyright (c) 2004-2018, Apple Inc.
+    Copyright (c) 2004-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -17,39 +17,6 @@
 // Properties describe values within a managed object. There are different types of properties, each of them represented by a subclass which encapsulates the specific property behavior.
 API_AVAILABLE(macosx(10.4),ios(3.0))
 @interface NSPropertyDescription : NSObject <NSCoding, NSCopying> {
-#if (!__OBJC2__)
-@private
-	NSString *_versionHashModifier;
-	id _underlyingProperty2;
-	NSData *_versionHash;
-    NSEntityDescription *_entity;
-    NSString *_name;
-    NSArray *_validationPredicates;
-    NSArray *_validationWarnings;
-    __strong void *_extraIvars;
-    NSMutableDictionary *_userInfo;
-    struct __propertyDescriptionFlags {
-        unsigned int _isReadOnly:1;
-        unsigned int _isTransient:1;
-        unsigned int _isOptional:1;
-        unsigned int _isIndexed:1;
-        unsigned int _skipValidation:1;
-        unsigned int _isIndexedBySpotlight:1;
-        unsigned int _isStoredInExternalRecord:1;
-		unsigned int _extraIvarsAreInDataBlob:1;
-        unsigned int _isOrdered:1;
-        
-        unsigned int _hasMaxValueInExtraIvars:1;
-        unsigned int _hasMinValueInExtraIvars:1;
-        unsigned int _storeBinaryDataExternally:1;
-        unsigned int _preserveValueOnDelete:1;
-        unsigned int _isTriggerBacked:1;
-        unsigned int _isFileBackedFuture:1;
-        
-        unsigned int _reservedPropertyDescription:17;
-    } _propertyDescriptionFlags;    
-	long _entitysReferenceIDForProperty;
-#endif
 }
 
 @property (nonatomic, readonly, assign) NSEntityDescription *entity;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPropertyMapping.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPropertyMapping.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPropertyMapping.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPropertyMapping.h	2019-05-24 22:53:06.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSPropertyMapping.h
     Core Data
-    Copyright (c) 2004-2018, Apple Inc.
+    Copyright (c) 2004-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -15,19 +15,6 @@
 
 API_AVAILABLE(macosx(10.5),ios(3.0))
 @interface NSPropertyMapping : NSObject {
-#if (!__OBJC2__)
-    @private
-    void *_reserved;
-    NSArray *_transformValidations;
-    NSArray *_propertyTransforms;
-    NSString *_name;
-    NSExpression *_valueExpression;
-    NSDictionary *_userInfo;
-    struct __propertyMappingFlags {
-        unsigned int _isInUse:1;
-        unsigned int _reservedPropertyMapping:31;
-    } _propertyMappingFlags;
-#endif
 }
 
 /* Returns/sets the name of the property in the destination entity for the mapping.  
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSQueryGenerationToken.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSQueryGenerationToken.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSQueryGenerationToken.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSQueryGenerationToken.h	2019-05-24 22:53:07.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSQueryGenerationToken.h
     Core Data
-    Copyright (c) 2016-2018, Apple Inc.
+    Copyright (c) 2016-2019, Apple Inc.
     All rights reserved.
 */
 #import <Foundation/NSArray.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSRelationshipDescription.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSRelationshipDescription.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSRelationshipDescription.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSRelationshipDescription.h	2019-05-24 22:53:06.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSRelationshipDescription.h
     Core Data
-    Copyright (c) 2004-2018, Apple Inc.
+    Copyright (c) 2004-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -22,18 +22,6 @@
 // Relationships represent references to other objects. They usually come in pairs, where the reference back is called the "inverse".
 API_AVAILABLE(macosx(10.4),ios(3.0))
 @interface NSRelationshipDescription : NSPropertyDescription {
-#if (!__OBJC2__)
-@private
-	void *_reserved5;
-	void *_reserved6;
-    NSEntityDescription *_destinationEntity;
-    NSString *_lazyDestinationEntityName;
-    NSRelationshipDescription *_inverseRelationship;
-    NSString *_lazyInverseRelationshipName;
-    unsigned long _maxCount;
-    unsigned long _minCount;
-    NSDeleteRule _deleteRule;
-#endif
 }
 
 @property (nullable, nonatomic, assign) NSEntityDescription *destinationEntity;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSSaveChangesRequest.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSSaveChangesRequest.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSSaveChangesRequest.h	2018-09-18 19:11:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSSaveChangesRequest.h	2019-05-24 22:53:07.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSSaveChangesRequest.h
     Core Data
-    Copyright (c) 2004-2018, Apple Inc.
+    Copyright (c) 2004-2019, Apple Inc.
     All rights reserved.
 */
 
@@ -16,15 +16,6 @@
 
 API_AVAILABLE(macosx(10.7),ios(5.0))
 @interface NSSaveChangesRequest : NSPersistentStoreRequest {
-#if (!__OBJC2__)
-@private
-    NSSet *_insertedObjects;
-    NSSet *_updatedObjects;
-    NSSet *_deletedObjects;
-    NSSet* _optimisticallyLockedObjects;
-	uintptr_t _flags;
-	void* _reserved1;
-#endif
 }
 
 // Default initializer.

```