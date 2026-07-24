#CoreSpotlight.framework
https://github.com/dotnet/macios/pull/26279

``` diff
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSImportExtension.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSImportExtension.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSImportExtension.h	2026-04-18 19:09:21
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSImportExtension.h	2026-05-23 02:29:05
@@ -7,7 +7,7 @@
 
 #import <CoreSpotlight/CSSearchableItemAttributeSet.h>
 
-API_AVAILABLE(macos(12.0), ios(15.0)) API_UNAVAILABLE(tvos)
+API_AVAILABLE(macos(12.0), ios(15.0)) API_UNAVAILABLE(tvos, watchos)
 @interface CSImportExtension : NSObject <NSExtensionRequestHandling>
 
 // The developer should implement this method to import the file located at contentURL, and update the provided attributes.
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSIndexExtensionRequestHandler.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSIndexExtensionRequestHandler.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSIndexExtensionRequestHandler.h	2026-04-18 19:09:21
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSIndexExtensionRequestHandler.h	2026-05-23 02:29:06
@@ -8,8 +8,9 @@
 #import <CoreSpotlight/CSSearchableIndex.h>
 #import <CoreSpotlight/CSBase.h>
 
-CS_CLASS_AVAILABLE(10_13, 9_0)
-CS_TVOS_UNAVAILABLE
+__attribute__((visibility("default")))
+API_AVAILABLE(macos(10.13), ios(9.0))
+API_UNAVAILABLE(tvos, watchos)
 @interface CSIndexExtensionRequestHandler : NSObject <NSExtensionRequestHandling,CSSearchableIndexDelegate>
 
 @end
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSPerson.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSPerson.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSPerson.h	2026-04-18 19:09:21
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSPerson.h	2026-05-23 02:29:06
@@ -10,7 +10,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 CS_CLASS_AVAILABLE(10_13, 9_0)
-CS_TVOS_UNAVAILABLE
+API_UNAVAILABLE(tvos, watchos)
 @interface CSPerson : NSObject <NSSecureCoding,NSCopying>
 
 - (instancetype)initWithDisplayName:(nullable NSString *)displayName handles:(NSArray<NSString*> *)handles handleIdentifier:(NSString *)handleIdentifier;
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchQuery.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchQuery.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchQuery.h	2026-04-18 19:09:21
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchQuery.h	2026-05-23 02:29:05
@@ -9,14 +9,14 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-CORESPOTLIGHT_EXPORT NSErrorDomain const CSSearchQueryErrorDomain API_AVAILABLE(macos(10.13), ios(10.0)) CS_TVOS_UNAVAILABLE;
+CORESPOTLIGHT_EXPORT NSErrorDomain const CSSearchQueryErrorDomain API_AVAILABLE(macos(10.13), ios(10.0)) API_UNAVAILABLE(tvos, watchos);
 
 typedef NS_ENUM(NSInteger, CSSearchQueryErrorCode) {
     CSSearchQueryErrorCodeUnknown = -2000,
     CSSearchQueryErrorCodeIndexUnreachable = -2001,
     CSSearchQueryErrorCodeInvalidQuery = -2002,
     CSSearchQueryErrorCodeCancelled = -2003,
-} API_AVAILABLE(macos(10.13), ios(10.0)) CS_TVOS_UNAVAILABLE;
+} API_AVAILABLE(macos(10.13), ios(10.0)) API_UNAVAILABLE(tvos, watchos);
 
 typedef NS_OPTIONS(NSUInteger, CSSearchQuerySourceOptions) {
     CSSearchQuerySourceOptionDefault = 0,
@@ -25,7 +25,7 @@
 
 @class CSSearchableItem;
 
-API_AVAILABLE(macos(10.13), ios(10.0)) CS_TVOS_UNAVAILABLE
+API_AVAILABLE(macos(10.13), ios(10.0)) API_UNAVAILABLE(tvos, watchos)
 @interface CSSearchQueryContext : NSObject<NSSecureCoding, NSCopying>
 
 @property (nonatomic, strong) NSArray<NSString *> *fetchAttributes;
@@ -35,13 +35,13 @@
 @property (nonatomic, assign) CSSearchQuerySourceOptions sourceOptions API_AVAILABLE(macos(13));
 @end
 
-API_AVAILABLE(macos(10.13), ios(10.0)) CS_TVOS_UNAVAILABLE
+API_AVAILABLE(macos(10.13), ios(10.0)) API_UNAVAILABLE(tvos, watchos)
 @interface CSSearchQuery : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
 
 // queryString: The query string (e.g., 'contentType == "public.email-message" && subject != "Re:*"')
-- (instancetype)initWithQueryString:(NSString * _Nonnull)queryString queryContext:(CSSearchQueryContext * _Nullable)queryContext NS_DESIGNATED_INITIALIZER API_AVAILABLE(macos(13.0), ios(16.0)) CS_TVOS_UNAVAILABLE;
+- (instancetype)initWithQueryString:(NSString * _Nonnull)queryString queryContext:(CSSearchQueryContext * _Nullable)queryContext NS_DESIGNATED_INITIALIZER API_AVAILABLE(macos(13.0), ios(16.0)) API_UNAVAILABLE(tvos, watchos);
 
 // queryString: The query string (e.g., 'contentType == "public.email-message" && subject != "Re:*"')
 // attributes: The attributes to be fetched for the searchable items
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableIndex.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableIndex.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableIndex.h	2026-04-23 01:02:19
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableIndex.h	2026-05-29 00:22:27
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-CORESPOTLIGHT_EXPORT NSString * const CSIndexErrorDomain CS_AVAILABLE(10_13, 9_0) CS_TVOS_UNAVAILABLE;
+CORESPOTLIGHT_EXPORT NSString * const CSIndexErrorDomain CS_AVAILABLE(10_13, 9_0) API_UNAVAILABLE(tvos, watchos);
 
 typedef NS_ENUM(NSInteger, CSIndexErrorCode) {
     CSIndexErrorCodeUnknownError =                               -1,
@@ -21,16 +21,18 @@
     CSIndexErrorCodeQuotaExceeded =                           -1004, //Quota for bundle was exceeded
     CSIndexErrorCodeIndexingUnsupported =                     -1005, //Indexing isn't supported on this device
     CSIndexErrorCodeMismatchedClientState =                   -1006, //The expected client state did not match the indexed one.
-} CS_AVAILABLE(10_13, 9_0) CS_TVOS_UNAVAILABLE;
+} CS_AVAILABLE(10_13, 9_0) API_UNAVAILABLE(tvos, watchos);
 
 @protocol CSSearchableIndexDelegate;
 
 CS_CLASS_AVAILABLE(10_13, 9_0)
-CS_TVOS_UNAVAILABLE
+API_UNAVAILABLE(tvos, watchos)
 @interface CSSearchableIndex : NSObject
 
 @property (weak,nullable) id<CSSearchableIndexDelegate> indexDelegate;
 
+@property (nonatomic, readonly) NSFileProtectionType protectionClass API_AVAILABLE(macos(27.0), ios(27.0), visionos(27.0)) API_UNAVAILABLE(watchos, tvos);
+
 // Not all devices support indexing.  Call this method to check if indexing is supported on the current device.
 + (BOOL)isIndexingAvailable;
 
@@ -63,7 +65,7 @@
 @end
 
 CS_AVAILABLE(10_13, 9_0)
-CS_TVOS_UNAVAILABLE
+API_UNAVAILABLE(tvos, watchos)
 @interface CSSearchableIndex (CSOptionalBatching)
 
 // Batching:
@@ -101,7 +103,7 @@
 @end
 
 CS_AVAILABLE(14_0, 17_0)
-CS_TVOS_UNAVAILABLE
+API_UNAVAILABLE(tvos, watchos)
 @interface CSSearchableIndex (CSOptionalBatchingWithExpectedState)
 // End a batch passing in client state information to be persisted in the index. The completion handler will be called with an error, and the new state will not be persisted, if the expectedClientState does not match the client state currently stored in the index. Otherwise, the completion handler will be called once the client state has been persisted.
 
@@ -111,7 +113,7 @@
 // An application that is long running should provide a CSSearchableIndexDelegate conforming object to handle communication from the index.
 // Alternatively, an app can provide an extension whose request handler conforms to this protocol and the extension will be called if the app isn't running.
 CS_AVAILABLE(10_13, 9_0)
-CS_TVOS_UNAVAILABLE
+API_UNAVAILABLE(tvos, watchos)
 @protocol CSSearchableIndexDelegate <NSObject>
 
 @required
@@ -139,13 +141,16 @@
 - (void)searchableIndexDidFinishThrottle:(CSSearchableIndex *)searchableIndex;
 
 // The developer may provide a NSData representation if type was specified in providerDataTypeIdentifiers property.
-- (nullable NSData *)dataForSearchableIndex:(CSSearchableIndex *)searchableIndex itemIdentifier:(NSString *)itemIdentifier typeIdentifier:(NSString *)typeIdentifier error:(out NSError ** __nullable)outError CS_AVAILABLE(10_13, 11_0) CS_TVOS_UNAVAILABLE;
+- (nullable NSData *)dataForSearchableIndex:(CSSearchableIndex *)searchableIndex itemIdentifier:(NSString *)itemIdentifier typeIdentifier:(NSString *)typeIdentifier error:(out NSError ** __nullable)outError CS_AVAILABLE(10_13, 11_0) API_UNAVAILABLE(tvos, watchos);
 
 // The developer may provide a NSURL to file representation representation if type was specified from providerDataTypeIdentifiers or providerInPlaceFileTypeIdentifiers property.
-- (nullable NSURL *)fileURLForSearchableIndex:(CSSearchableIndex *)searchableIndex itemIdentifier:(NSString *)itemIdentifier typeIdentifier:(NSString *)typeIdentifier inPlace:(BOOL)inPlace error:(out NSError ** __nullable)outError CS_AVAILABLE(10_13, 11_0) CS_TVOS_UNAVAILABLE;
+- (nullable NSURL *)fileURLForSearchableIndex:(CSSearchableIndex *)searchableIndex itemIdentifier:(NSString *)itemIdentifier typeIdentifier:(NSString *)typeIdentifier inPlace:(BOOL)inPlace error:(out NSError ** __nullable)outError CS_AVAILABLE(10_13, 11_0) API_UNAVAILABLE(tvos, watchos);
 
-// The index requests that the delegate provide searchable items for the provided identifiers
-- (void)searchableItemsForIdentifiers:(NSArray <NSString *> *)identifiers searchableItemsHandler:(void (^)(NSArray<CSSearchableItem *> *items))searchableItemsHandler NS_AVAILABLE(15_4, 18_4);
+// The index requests that the delegate provide searchable items for the provided identifiers with the default protection class
+- (void)searchableItemsForIdentifiers:(NSArray <NSString *> *)identifiers searchableItemsHandler:(void (^)(NSArray<CSSearchableItem *> *items))searchableItemsHandler NS_SWIFT_ASYNC(2) API_AVAILABLE(macos(15.4), ios(18.4), visionos(41.4)) API_UNAVAILABLE(watchos, tvos);
+
+// The index requests that the delegate provide searchable items for the provided identifiers in the specified protection class
+- (void)searchableItemsForIdentifiers:(NSArray <NSString *> *)identifiers protectionClass:(NSFileProtectionType)protectionClass searchableItemsHandler:(void (^)(NSArray<CSSearchableItem *> *items))searchableItemsHandler NS_SWIFT_ASYNC(3) API_AVAILABLE(macos(27.0), ios(27.0), visionos(27.0)) API_UNAVAILABLE(watchos, tvos);
 
 // The developer may want to be notified when an item has been updated with specific attributes (see: CSSearchableItemUpdateListenerOptions for Apple Intelligence attributes)
 - (void)searchableItemsDidUpdate:(NSArray<CSSearchableItem *> *)items NS_AVAILABLE(15_4, 18_4);
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableIndexDescription.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableIndexDescription.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableIndexDescription.h	1969-12-31 19:00:00
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableIndexDescription.h	2026-05-23 02:29:06
@@ -0,0 +1,18 @@
+//
+//  CSSearchableIndexDescription.h
+//  CoreSpotlight
+//
+//  Copyright © 2026 Apple Inc. All rights reserved.
+//
+
+#import <CoreSpotlight/CSBase.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macos(27.0), ios(27.0), visionos(27.0)) API_UNAVAILABLE(watchos, tvos)
+@interface CSSearchableIndexDescription : NSObject <NSSecureCoding, NSCopying>
+
+@property (nonatomic, readonly, nullable) NSFileProtectionType protectionClass;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItem.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItem.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItem.h	2026-04-18 19:19:39
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItem.h	2026-05-23 02:10:32
@@ -14,8 +14,8 @@
 // method will get called with CSSearchableItemActionType, followed by  application:continueUserActivity:restorationHandler:
 // with an NSUserActivity where the userInfo dictionary has a key value pair where CSSearchableItemActivityIdentifier is the key
 // and the value is the uniqueIdentifier used when creating the item.
-CORESPOTLIGHT_EXPORT NSString * const CSSearchableItemActionType CS_AVAILABLE(10_13, 9_0) CS_TVOS_UNAVAILABLE;
-CORESPOTLIGHT_EXPORT NSString * const CSSearchableItemActivityIdentifier CS_AVAILABLE(10_13, 9_0) CS_TVOS_UNAVAILABLE;
+CORESPOTLIGHT_EXPORT NSString * const CSSearchableItemActionType CS_AVAILABLE(10_13, 9_0) API_UNAVAILABLE(tvos, watchos);
+CORESPOTLIGHT_EXPORT NSString * const CSSearchableItemActivityIdentifier CS_AVAILABLE(10_13, 9_0) API_UNAVAILABLE(tvos, watchos);
 
 // For custom actions on iOS, the userInfo dictionary also has another key value pair where CSActionIdentifier is the key
 // and the value is the action tapped in the UI based on what was indexed by the app.
@@ -30,8 +30,8 @@
 //    <key>CoreSpotlightContinuation</key>
 //    <true/>
 //
-CORESPOTLIGHT_EXPORT NSString * const CSQueryContinuationActionType CS_AVAILABLE(10_13, 10_0) CS_TVOS_UNAVAILABLE;
-CORESPOTLIGHT_EXPORT NSString * const CSSearchQueryString CS_AVAILABLE(10_13, 10_0) CS_TVOS_UNAVAILABLE;
+CORESPOTLIGHT_EXPORT NSString * const CSQueryContinuationActionType CS_AVAILABLE(10_13, 10_0) API_UNAVAILABLE(tvos, watchos);
+CORESPOTLIGHT_EXPORT NSString * const CSSearchQueryString CS_AVAILABLE(10_13, 10_0) API_UNAVAILABLE(tvos, watchos);
 
 typedef NS_OPTIONS(NSUInteger, CSSearchableItemUpdateListenerOptions) {
     CSSearchableItemUpdateListenerOptionDefault = 0,
@@ -40,7 +40,7 @@
 } NS_SWIFT_NAME(CSSearchableItem.UpdateListenerOptions) API_AVAILABLE(macos(15_4), ios(18_4));
 
 CS_CLASS_AVAILABLE(10_13, 9_0)
-CS_TVOS_UNAVAILABLE
+API_UNAVAILABLE(tvos, watchos)
 @interface CSSearchableItem : NSObject <NSSecureCoding, NSCopying>
 
 // uniqueIdentifier can be null, in which case one will be generated.
@@ -50,7 +50,7 @@
                             attributeSet:(CSSearchableItemAttributeSet *)attributeSet;
 
 // For comparison of items ranked by the query
-- (NSComparisonResult)compareByRank:(CSSearchableItem *)other API_AVAILABLE(macos(13.0), ios(16.0)) CS_TVOS_UNAVAILABLE;
+- (NSComparisonResult)compareByRank:(CSSearchableItem *)other API_AVAILABLE(macos(13.0), ios(16.0)) API_UNAVAILABLE(tvos, watchos);
 
 // Should be unique to your application group.
 // REQUIRED since this is the way you will refer to the item to update the index / delete it from the index
@@ -74,11 +74,11 @@
 // By default index insertions are treated as a full delete of any existing item, followed by an insert, and the client needs to specify whether or not this should be treated as an update.
 // If an item is marked as an update, but does not already exist in the index, it will be dropped during the attempted indexing.
 // In update mode, attributes can be marked as deleted by setting their value to nil.
-@property (assign) BOOL isUpdate API_AVAILABLE(macos(10.11), ios(9.0)) CS_TVOS_UNAVAILABLE;
+@property (assign) BOOL isUpdate API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(tvos, watchos);
 
 // An option flag to specify whether to listen for specific attribute updates that Spotlight can provide.
 // A developer may be notified by a call of searchableItemsDidUpdate to its delegate, where specific properties will be available on the item.
-@property (assign) CSSearchableItemUpdateListenerOptions updateListenerOptions NS_AVAILABLE(15_4, 18_4);
+@property (assign) CSSearchableItemUpdateListenerOptions updateListenerOptions API_AVAILABLE(macos(15.4), ios(18.4));
 
 @end
 
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet.h	2026-04-18 19:09:21
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet.h	2026-05-23 02:29:05
@@ -14,20 +14,20 @@
 NS_ASSUME_NONNULL_BEGIN
 
 CS_CLASS_AVAILABLE(10_13, 9_0)
-CS_TVOS_UNAVAILABLE
+API_UNAVAILABLE(tvos, watchos)
 // CSSearchableItemAttribute encapsulates a set of properties of an CSSearchableItem.
 // CSSearchableItemAttribute set should only be mutated from one thread at a time. Concurrent access to properties has undefined behavior.
 @interface CSSearchableItemAttributeSet : NSObject <NSCopying,NSSecureCoding>
 
 //Creates an attribute set for the given content type.
-- (instancetype)initWithItemContentType:(nonnull NSString *)itemContentType API_DEPRECATED("Use initWithContentType instead", macos(10.13, API_TO_BE_DEPRECATED), ios(9.0, API_TO_BE_DEPRECATED)) CS_TVOS_UNAVAILABLE;
-- (instancetype)initWithContentType:(nonnull UTType *)contentType NS_AVAILABLE(11_0, 14_0) CS_TVOS_UNAVAILABLE;
+- (instancetype)initWithItemContentType:(nonnull NSString *)itemContentType API_DEPRECATED("Use initWithContentType instead", macos(10.13, API_TO_BE_DEPRECATED), ios(9.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(tvos, watchos);
+- (instancetype)initWithContentType:(nonnull UTType *)contentType NS_AVAILABLE(11_0, 14_0) API_UNAVAILABLE(tvos, watchos);
 
 @end
 
 //CSLocalizedString can be used in place of NSString to support localization
 CS_CLASS_AVAILABLE(10_13, 9_0)
-CS_TVOS_UNAVAILABLE
+API_UNAVAILABLE(tvos, watchos)
 @interface CSLocalizedString : NSString
 
 //Takes a dictionary of preferred codes to the localized string for that language
@@ -40,7 +40,7 @@
 
 //CSCustomAttributeKey allows you to specify a custom attribute as well as various other properties of that attribute.
 CS_CLASS_AVAILABLE(10_13, 9_0)
-CS_TVOS_UNAVAILABLE
+API_UNAVAILABLE(tvos, watchos)
 @interface CSCustomAttributeKey : NSObject <NSCopying,NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -73,7 +73,7 @@
 
 //Use these methods to set custom attributes on an attribute set
 //Values must be common plist types (NSString,NSNumber,NSNull,NSData,NSDate) or CSPerson, or arrays (NSArray) of these types.
-CS_AVAILABLE(10_13, 9_0) CS_TVOS_UNAVAILABLE
+API_AVAILABLE(macos(10.13), ios(9.0)) API_UNAVAILABLE(tvos, watchos)
 @interface CSSearchableItemAttributeSet (CSCustomAttributes)
 
 - (void)setValue:(nullable id<NSSecureCoding>)value forCustomKey:(CSCustomAttributeKey *)key;
@@ -84,7 +84,7 @@
 #if __OBJC2__
 
 //Attributes to be indexed for a given NSUserActivity
-CS_AVAILABLE(10_13, 9_0) CS_TVOS_UNAVAILABLE
+API_AVAILABLE(macos(10.13), ios(9.0)) API_UNAVAILABLE(tvos, watchos)
 @interface NSUserActivity (CSSearchableItemAttributeSet)
 
 @property (nullable, copy) CSSearchableItemAttributeSet *contentAttributeSet;
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_Documents.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_Documents.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_Documents.h	2026-04-18 19:09:21
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_Documents.h	2026-05-23 02:29:06
@@ -7,7 +7,7 @@
 
 #import <CoreSpotlight/CSSearchableItemAttributeSet.h>
 
-CS_AVAILABLE(10_13, 9_0) CS_TVOS_UNAVAILABLE
+API_AVAILABLE(macos(10.13), ios(9.0)) API_UNAVAILABLE(tvos, watchos)
 @interface CSSearchableItemAttributeSet (CSDocuments)
 
 ///Subject of the this item.
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_Events.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_Events.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_Events.h	2026-04-18 19:09:21
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_Events.h	2026-05-23 02:29:05
@@ -7,7 +7,7 @@
 
 #import <CoreSpotlight/CSSearchableItemAttributeSet.h>
 
-CS_AVAILABLE(10_13, 9_0) CS_TVOS_UNAVAILABLE
+API_AVAILABLE(macos(10.13), ios(9.0)) API_UNAVAILABLE(tvos, watchos)
 @interface CSSearchableItemAttributeSet (CSEvents)
 
 //Date this item is due.
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_General.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_General.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_General.h	2026-04-23 01:07:39
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_General.h	2026-05-29 23:32:09
@@ -7,7 +7,7 @@
 
 #import <CoreSpotlight/CSSearchableItemAttributeSet.h>
 
-CS_AVAILABLE(10_13, 9_0) CS_TVOS_UNAVAILABLE
+API_AVAILABLE(macos(10.13), ios(9.0)) API_UNAVAILABLE(tvos, watchos)
 @interface CSSearchableItemAttributeSet (CSGeneral)
 
 //A localized string to be displayed in the UI for this item.
@@ -38,7 +38,7 @@
 @property(nullable, copy) NSString *relatedUniqueIdentifier;
 
 //For activities, this is the unique identifier for an item this activity is related to. Unlike relatedUniqueIdentifier, this attribute does not link the life time of the items.
-@property(nullable, copy) NSString *weakRelatedUniqueIdentifier CS_AVAILABLE(10_13, 10_0) CS_TVOS_UNAVAILABLE;
+@property(nullable, copy) NSString *weakRelatedUniqueIdentifier API_AVAILABLE(macos(10.13), ios(10.0)) API_UNAVAILABLE(tvos, watchos);
 
 
 //This is the date that the last metadata attribute was changed.
@@ -63,28 +63,28 @@
 //This property is used to indicate if the indexed item was created by the user
 //It is used to distinguish pushed app content from content that required explicit user interaction
 //Example content that may set this field: user created notes, documents
-@property(nullable, strong, getter=isUserCreated) NSNumber *userCreated CS_AVAILABLE(10_13, 11_0) CS_TVOS_UNAVAILABLE;
+@property(nullable, strong, getter=isUserCreated) NSNumber *userCreated API_AVAILABLE(macos(10.13), ios(11.0)) API_UNAVAILABLE(tvos, watchos);
 
 //This property is used to indicate if the indexed item has been purchased or otherwise acquired by the user
 //Example content are songs bought by a user and made searchable
-@property(nullable, strong, getter=isUserOwned) NSNumber *userOwned CS_AVAILABLE(10_13, 11_0) CS_TVOS_UNAVAILABLE;
+@property(nullable, strong, getter=isUserOwned) NSNumber *userOwned API_AVAILABLE(macos(10.13), ios(11.0)) API_UNAVAILABLE(tvos, watchos);
 
 //This property is used to indicate if the indexed item was selected by the user
 //It is used to distinguish pushed app content from content that a user has chosen to add to a collection
 //Example content that may set this field: downloaded media content, bookmarked websites/news articles
-@property(nullable, strong, getter=isUserCurated) NSNumber *userCurated CS_AVAILABLE(10_13, 11_0) CS_TVOS_UNAVAILABLE;
+@property(nullable, strong, getter=isUserCurated) NSNumber *userCurated API_AVAILABLE(macos(10.13), ios(11.0)) API_UNAVAILABLE(tvos, watchos);
 
 //This property allows content donors to provide a ranking signal to each indexed item
 //It will inform the ranker, allowing it to distinguish more easily between otherwise similar items
 //This is query-independent and should be used to indicate the relative importance of an item w.r.t. all other items for the same application
 //Expected value ∈ [0-100]; preferably integral values
 //Monotonically increasing with larger values being considered better results
-@property(nullable, strong) NSNumber *rankingHint CS_AVAILABLE(10_13, 11_0) CS_TVOS_UNAVAILABLE;
+@property(nullable, strong) NSNumber *rankingHint API_AVAILABLE(macos(10.13), ios(11.0)) API_UNAVAILABLE(tvos, watchos);
 
 // This property has the same semantics as -[CSSearchableItem domainIdentifier].
 // It can be set on the contentAttributeSet property of a NSUserActivity instance and then used to delete the user activity
 // by calling [[CSSearchableIndex defaultSearchableIndex] deleteSearchableItemsWithDomainIdentifiers:].
-@property(nullable, copy) NSString *domainIdentifier CS_AVAILABLE(10_13, 10_0) CS_TVOS_UNAVAILABLE;
+@property(nullable, copy) NSString *domainIdentifier API_AVAILABLE(macos(10.13), ios(10.0)) API_UNAVAILABLE(tvos, watchos);
 
 @property(nonatomic, nullable, copy, readonly) NSString *textContentSummary NS_AVAILABLE(15_4, 18_4);
 
@@ -93,7 +93,7 @@
 
 @end
 
-CS_AVAILABLE(10_13, 9_0) CS_TVOS_UNAVAILABLE
+API_AVAILABLE(macos(10.13), ios(9.0)) API_UNAVAILABLE(tvos, watchos)
 @interface CSSearchableItemAttributeSet (CSActionExtras)
 // If supportsPhoneCall is 1 and the item has the phoneNumbers property, then the phone number may be used to initiate phone calls. This should be used to indicate that using the phone number is appropriate, and a primary action for the user. For example, supportsPhoneCall would be set on a business, but not an academic paper that happens to have phone numbers for the authors or the institution.
 @property(nullable, strong) NSNumber *supportsPhoneCall;
@@ -109,7 +109,7 @@
 
 @end
 
-CS_AVAILABLE(10_13, 9_0) CS_TVOS_UNAVAILABLE
+API_AVAILABLE(macos(10.13), ios(9.0)) API_UNAVAILABLE(tvos, watchos)
 @interface CSSearchableItemAttributeSet(CSContainment)
 @property(nullable, copy) NSString *containerTitle;
 @property(nullable, copy) NSString *containerDisplayName;
@@ -117,17 +117,17 @@
 @property(nullable, strong) NSNumber *containerOrder;
 @end
 
-CS_AVAILABLE(10_13, 9_0) CS_TVOS_UNAVAILABLE
+API_AVAILABLE(macos(10.13), ios(9.0)) API_UNAVAILABLE(tvos, watchos)
 @interface CSSearchableItemAttributeSet (CSItemProvider)
 // The string value of type identifier can only be used by one providerTypeIdentifier array.
 
 // An array of types identifiers that owner can provided a NSData representation.
-@property(nullable, copy) NSArray<NSString *> *providerDataTypeIdentifiers CS_AVAILABLE(10_13, 11_0) CS_TVOS_UNAVAILABLE;
+@property(nullable, copy) NSArray<NSString *> *providerDataTypeIdentifiers API_AVAILABLE(macos(10.13), ios(11.0)) API_UNAVAILABLE(tvos, watchos);
 
 // An array of types identifiers that owner can provided a NSURL to file representation.
-@property(nullable, copy) NSArray<NSString *> *providerFileTypeIdentifiers CS_AVAILABLE(10_13, 11_0) CS_TVOS_UNAVAILABLE;
+@property(nullable, copy) NSArray<NSString *> *providerFileTypeIdentifiers API_AVAILABLE(macos(10.13), ios(11.0)) API_UNAVAILABLE(tvos, watchos);
 
 // An array of types identifiers that owner can provided a NSURL to inplace file representation.
-@property(nullable, copy) NSArray<NSString *> *providerInPlaceFileTypeIdentifiers CS_AVAILABLE(10_13, 11_0) CS_TVOS_UNAVAILABLE;
+@property(nullable, copy) NSArray<NSString *> *providerInPlaceFileTypeIdentifiers API_AVAILABLE(macos(10.13), ios(11.0)) API_UNAVAILABLE(tvos, watchos);
 
 @end
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_Images.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_Images.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_Images.h	2026-04-23 00:34:23
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_Images.h	2026-05-30 21:56:42
@@ -9,7 +9,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-CS_AVAILABLE(10_13, 9_0) CS_TVOS_UNAVAILABLE
+API_AVAILABLE(macos(10.13), ios(9.0)) API_UNAVAILABLE(tvos, watchos)
 @interface CSSearchableItemAttributeSet (CSImages)
 
 //The height of the item in pixels (ie Image height or Video frame height)
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_Media.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_Media.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_Media.h	2026-04-23 01:02:19
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_Media.h	2026-05-29 00:22:28
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-CS_AVAILABLE(10_13, 9_0) CS_TVOS_UNAVAILABLE
+API_AVAILABLE(macos(10.13), ios(9.0)) API_UNAVAILABLE(tvos, watchos)
 @interface CSSearchableItemAttributeSet (CSMedia)
 
 //The list of editor/editors that have worked on this item.
@@ -158,7 +158,7 @@
 
 @end
 
-CS_AVAILABLE(10_13, 9_0) CS_TVOS_UNAVAILABLE
+API_AVAILABLE(macos(10.13), ios(9.0)) API_UNAVAILABLE(tvos, watchos)
 @interface CSSearchableItemAttributeSet (CSMusic)
 
 //The sample rate of the audio data contained in the file. The sample rate is a
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_Messaging.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_Messaging.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_Messaging.h	2026-04-23 01:02:19
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_Messaging.h	2026-05-29 00:22:27
@@ -17,7 +17,7 @@
 CORESPOTLIGHT_EXPORT NSString * const CSMailboxTrash NS_AVAILABLE(10_11, 9_0);
 CORESPOTLIGHT_EXPORT NSString * const CSMailboxArchive NS_AVAILABLE(10_11, 9_0);
 
-CS_AVAILABLE(10_13, 9_0) CS_TVOS_UNAVAILABLE
+API_AVAILABLE(macos(10.13), ios(9.0)) API_UNAVAILABLE(tvos, watchos)
 @interface CSSearchableItemAttributeSet (CSMessaging)
 
 //Unique identifier for the account the item is associated with, if any
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_Places.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_Places.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_Places.h	2026-04-18 19:09:21
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_Places.h	2026-05-23 02:29:05
@@ -7,7 +7,7 @@
 
 #import <CoreSpotlight/CSSearchableItemAttributeSet.h>
 
-CS_AVAILABLE(10_13, 9_0) CS_TVOS_UNAVAILABLE
+API_AVAILABLE(macos(10.13), ios(9.0)) API_UNAVAILABLE(tvos, watchos)
 @interface CSSearchableItemAttributeSet (CSPlaces)
 
 //A publishable entry providing a synopsis of the contents of the item.
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSuggestion.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSuggestion.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSuggestion.h	2026-04-18 19:09:21
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSuggestion.h	2026-05-23 02:29:06
@@ -10,16 +10,16 @@
 NS_ASSUME_NONNULL_BEGIN
 
 NS_SWIFT_NAME(suggestionHighlight)
-CORESPOTLIGHT_EXPORT NSAttributedStringKey const CSSuggestionHighlightAttributeName API_AVAILABLE(macos(13.0), ios(16.0)) CS_TVOS_UNAVAILABLE;
+CORESPOTLIGHT_EXPORT NSAttributedStringKey const CSSuggestionHighlightAttributeName API_AVAILABLE(macos(13.0), ios(16.0)) API_UNAVAILABLE(tvos, watchos);
 
-API_AVAILABLE(macos(13.0), ios(16.0)) CS_TVOS_UNAVAILABLE
+API_AVAILABLE(macos(13.0), ios(16.0)) API_UNAVAILABLE(tvos, watchos)
 typedef NS_ENUM(NSInteger, CSSuggestionKind) {
     CSSuggestionKindNone,
     CSSuggestionKindCustom,
     CSSuggestionKindDefault,
 } NS_SWIFT_NAME(CSSuggestion.SuggestionKind);
 
-API_AVAILABLE(macos(13.0), ios(16.0)) CS_TVOS_UNAVAILABLE
+API_AVAILABLE(macos(13.0), ios(16.0)) API_UNAVAILABLE(tvos, watchos)
 @interface CSSuggestion : NSObject <NSSecureCoding, NSCopying>
 
 @property (nonnull, nonatomic, readonly) NSAttributedString *localizedAttributedSuggestion NS_REFINED_FOR_SWIFT;
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSUserQuery.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSUserQuery.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSUserQuery.h	2026-04-18 19:09:21
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSUserQuery.h	2026-05-23 02:29:05
@@ -11,14 +11,14 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(macos(15.0), ios(18.0)) CS_TVOS_UNAVAILABLE
+API_AVAILABLE(macos(15.0), ios(18.0)) API_UNAVAILABLE(tvos, watchos)
 typedef NS_ENUM(NSInteger, CSUserInteraction) {
     CSUserInteractionSelect,
     CSUserInteractionDefault=CSUserInteractionSelect,
     CSUserInteractionFocus,
 } NS_SWIFT_NAME(CSUserQuery.UserInteractionKind);
 
-API_AVAILABLE(macos(13.0), ios(16.0)) CS_TVOS_UNAVAILABLE
+API_AVAILABLE(macos(13.0), ios(16.0)) API_UNAVAILABLE(tvos, watchos)
 @interface CSUserQueryContext : CSSearchQueryContext
 
 + (CSUserQueryContext *)userQueryContext;
@@ -40,7 +40,7 @@
 
 @end
 
-API_AVAILABLE(macos(13.0), ios(16.0)) CS_TVOS_UNAVAILABLE
+API_AVAILABLE(macos(13.0), ios(16.0)) API_UNAVAILABLE(tvos, watchos)
 @interface CSUserQuery : CSSearchQuery
 
 + (void)prepare API_AVAILABLE(macos(15.0), ios(18.0));
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CoreSpotlight.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CoreSpotlight.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CoreSpotlight.h	2026-04-18 19:09:20
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CoreSpotlight.h	2026-05-23 02:29:05
@@ -21,6 +21,7 @@
 #import <CoreSpotlight/CSPerson.h>
 #import <CoreSpotlight/CSSearchQuery.h>
 #import <CoreSpotlight/CSSearchableIndex.h>
+#import <CoreSpotlight/CSSearchableIndexDescription.h>
 #import <CoreSpotlight/CSSearchableItem.h>
 #import <CoreSpotlight/CSSearchableItemAttributeSet.h>
 #import <CoreSpotlight/CSSearchableItemAttributeSet_Categories.h>

```