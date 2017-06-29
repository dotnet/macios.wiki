# Photos.framework
## Sebastien

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAsset.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAsset.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAsset.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAsset.h	2017-05-23 21:55:49.000000000 -0400
@@ -0,0 +1,53 @@
+//
+//  PHAsset.h
+//  Photos
+//
+//  Copyright © 2017 Apple, Inc. All rights reserved.
+//
+
+#import <Photos/PHObject.h>
+#import <Photos/PhotosTypes.h>
+#import <Photos/PHFetchResult.h>
+#import <Photos/PHPhotoLibrary.h>
+
+#import <ImageIO/ImageIO.h>
+#import <CoreLocation/CLLocation.h>
+
+@class PHFetchOptions;
+@class PHAssetCollection;
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE(10_13, 8_0) @interface PHAsset : PHObject
+
+#pragma mark - Properties
+
+@property (nonatomic, assign, readonly) PHAssetMediaType mediaType;
+@property (nonatomic, assign, readonly) PHAssetMediaSubtype mediaSubtypes;
+
+@property (nonatomic, assign, readonly) NSUInteger pixelWidth;
+@property (nonatomic, assign, readonly) NSUInteger pixelHeight;
+
+@property (nonatomic, strong, readonly, nullable) NSDate *creationDate;
+@property (nonatomic, strong, readonly, nullable) NSDate *modificationDate;
+
+@property (nonatomic, strong, readonly, nullable) CLLocation *location;
+
+@property (nonatomic, assign, readonly) NSTimeInterval duration;
+
+// a hidden asset will be excluded from moment collections, but may still be included in other smart or regular album collections
+@property (nonatomic, assign, readonly, getter=isHidden) BOOL hidden;
+
+@property (nonatomic, assign, readonly, getter=isFavorite) BOOL favorite;
+
+@property (nonatomic, assign, readonly) PHAssetSourceType sourceType NS_AVAILABLE(10_13, 9_0);
+
+#pragma mark - Fetching assets
+
++ (PHFetchResult<PHAsset *> *)fetchAssetsInAssetCollection:(PHAssetCollection *)assetCollection options:(nullable PHFetchOptions *)options;
++ (PHFetchResult<PHAsset *> *)fetchAssetsWithLocalIdentifiers:(NSArray<NSString *> *)identifiers options:(nullable PHFetchOptions *)options;
++ (nullable PHFetchResult<PHAsset *> *)fetchKeyAssetsInAssetCollection:(PHAssetCollection *)assetCollection options:(nullable PHFetchOptions *)options;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Photos.framework/Headers/PHChange.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PHChange.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Photos.framework/Headers/PHChange.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PHChange.h	2017-05-23 21:55:49.000000000 -0400
@@ -0,0 +1,84 @@
+//
+//  PHChange.h
+//  Photos
+//
+//  Copyright © 2017 Apple, Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <Photos/PHFetchResult.h>
+
+@class PHObject;
+@class PHObjectChangeDetails;
+@class PHFetchResultChangeDetails;
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE(10_13, 8_0) @interface PHChange : NSObject
+
+- (nullable PHObjectChangeDetails *)changeDetailsForObject:(PHObject *)object;
+- (nullable PHFetchResultChangeDetails *)changeDetailsForFetchResult:(PHFetchResult *)object;
+
+@end
+
+
+
+NS_CLASS_AVAILABLE(10_13, 8_0) @interface PHObjectChangeDetails<ObjectType: PHObject *> : NSObject
+
+// the object in the state before this change (returns the object that was passed in to changeDetailsForObject:)
+@property (atomic, strong, readonly) __kindof ObjectType objectBeforeChanges;
+
+// the object in the state after this change
+@property (atomic, strong, readonly, nullable) __kindof ObjectType objectAfterChanges;
+
+// YES if the image or video content for this object has been changed
+@property (atomic, readonly) BOOL assetContentChanged;
+
+// YES if the object was deleted
+@property (atomic, readonly) BOOL objectWasDeleted;
+
+@end
+
+
+
+NS_CLASS_AVAILABLE(10_13, 8_0) @interface PHFetchResultChangeDetails<ObjectType: PHObject *> : NSObject
+
+// fetch result with the state of the fetched objects before this change (returns the fetch result passed in to changeDetailsForFetchResult:)
+@property (atomic, strong, readonly) PHFetchResult<ObjectType> *fetchResultBeforeChanges;
+
+// fetch result with the state of the fetched objects after this change
+@property (atomic, strong, readonly) PHFetchResult<ObjectType> *fetchResultAfterChanges;
+
+// YES if the changes to this fetch result are described by the removed/inserted/changed details.
+// NO indicates that the scope of changes were too large and UI clients should do a full reload, incremental changes could not be provided
+@property (atomic, assign, readonly) BOOL hasIncrementalChanges;
+
+// The indexes of the removed items, relative to the 'before' state of the fetch result
+// returns nil if hasIncrementalChanges is NO
+@property (atomic, strong, readonly, nullable) NSIndexSet *removedIndexes;
+@property (atomic, strong, readonly) NSArray<ObjectType> *removedObjects;
+
+// The indexes of the inserted items, relative to the 'before' state of the fetch result after applying the removedIndexes
+// returns nil if hasIncrementalChanges is NO
+@property (atomic, strong, readonly, nullable) NSIndexSet *insertedIndexes;
+@property (atomic, strong, readonly) NSArray<ObjectType> *insertedObjects;
+
+// The indexes of the updated items, relative to the 'after' state of the fetch result
+// returns nil if hasIncrementalChanges is NO
+@property (atomic, strong, readonly, nullable) NSIndexSet *changedIndexes;
+@property (atomic, strong, readonly) NSArray<ObjectType> *changedObjects;
+
+// Enumerates the indexes of the moved items, relative to the 'before' state of the fetch result after applying the removedIndexes and insertedIndexes
+- (void)enumerateMovesWithBlock:(void(^)(NSUInteger fromIndex, NSUInteger toIndex))handler;
+
+// YES if there are moved items
+// returns NO if hasIncrementalChanges is NO
+@property (atomic, assign, readonly) BOOL hasMoves;
+
+
+// Provides a "diff" between 2 PHFetchResult objects.
++ (instancetype)changeDetailsFromFetchResult:(PHFetchResult<ObjectType> *)fromResult toFetchResult:(PHFetchResult<ObjectType> *)toResult changedObjects:(NSArray<ObjectType> *)changedObjects;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Photos.framework/Headers/PHCloudIdentifier.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PHCloudIdentifier.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Photos.framework/Headers/PHCloudIdentifier.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PHCloudIdentifier.h	2017-05-23 21:55:49.000000000 -0400
@@ -0,0 +1,34 @@
+//
+//  PHCloudIdentifier.h
+//  Photos
+//
+//  Copyright © 2017 Apple, Inc. All rights reserved.
+//
+
+#import <Photos/PHPhotoLibrary.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE(10_13, NA) @interface PHCloudIdentifier : NSObject <NSSecureCoding>
+
+/// If there is a failure to determine the global identifier for a local identifier, the notFoundIdentifier is provided in that array slot.
+@property (class, nonatomic, readonly) PHCloudIdentifier *notFoundIdentifier;
+
+@property (nonatomic, readonly) NSString *stringValue; /// For use in serialization
+
+- (instancetype)initWithStringValue:(NSString *)stringValue; /// Deserialization
+
+@end
+
+@interface PHPhotoLibrary (CloudIdentifiers)
+
+/// These two methods can be very expensive so they should be used sparingly for batch lookup of all needed identifiers. Clients should work in terms of local identifiers and call these methods only once after loading from and before saving to persistent storage.
+- (NSArray<NSString *> *)localIdentifiersForCloudIdentifiers:(NSArray<PHCloudIdentifier *> *)cloudIdentifiers API_AVAILABLE(macos(10.13));
+- (NSArray<PHCloudIdentifier *> *)cloudIdentifiersForLocalIdentifiers:(NSArray<NSString *> *)localIdentifiers API_AVAILABLE(macos(10.13));
+
+@end
+
+/// If the local object cannot be resolved from a global identifier, PHLocalIdentifierNotFound is provided in that array slot.
+extern NSString * const PHLocalIdentifierNotFound API_AVAILABLE(macos(10.13));
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Photos.framework/Headers/PHCollection.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PHCollection.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Photos.framework/Headers/PHCollection.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PHCollection.h	2017-05-23 21:55:49.000000000 -0400
@@ -0,0 +1,27 @@
+//
+//  PHCollection.h
+//  Photos
+//
+//  Copyright © 2017 Apple, Inc. All rights reserved.
+//
+//
+
+#import <Photos/PHObject.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE(10_13, 8_0) @interface PHCollection : PHObject
+@property (nonatomic, strong, readonly, nullable) NSString *localizedTitle;
+
+@end
+
+
+NS_CLASS_AVAILABLE(10_13, 8_0) @interface PHAssetCollection : PHCollection
+
+@end
+
+NS_CLASS_AVAILABLE(10_13, 8_0) @interface PHCollectionList : PHCollection
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Photos.framework/Headers/PHContentEditingInput.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PHContentEditingInput.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Photos.framework/Headers/PHContentEditingInput.h	2016-10-10 21:16:08.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PHContentEditingInput.h	2017-05-23 21:55:49.000000000 -0400
@@ -20,6 +20,7 @@
 
 @property (readonly, assign) PHAssetMediaType mediaType;
 @property (readonly, assign) PHAssetMediaSubtype mediaSubtypes;
+@property (readonly, assign) PHAssetPlaybackStyle playbackStyle;
 @property (readonly, copy, nullable) NSDate *creationDate;
 @property (readonly, copy, nullable) CLLocation *location;
 @property (readonly, copy, nullable) NSString *uniformTypeIdentifier;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Photos.framework/Headers/PHFetchOptions.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PHFetchOptions.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Photos.framework/Headers/PHFetchOptions.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PHFetchOptions.h	2017-05-23 21:55:49.000000000 -0400
@@ -0,0 +1,37 @@
+//
+//  PHFetchOptions.h
+//  Photos
+//
+//  Copyright © 2017 Apple, Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <Photos/PhotosTypes.h>
+
+@class PHObject;
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE(10_13, 8_0) @interface PHFetchOptions : NSObject <NSCopying>
+
+// Some predicates / sorts may be suboptimal and we will log
+@property (nonatomic, strong, nullable) NSPredicate *predicate;
+@property (nonatomic, strong, nullable) NSArray<NSSortDescriptor *> *sortDescriptors;
+
+// Whether hidden assets are included in fetch results. Defaults to NO
+@property (nonatomic, assign) BOOL includeHiddenAssets;
+
+// The asset source types included in the fetch results.  Defaults to PHAssetSourceTypeNone.
+// If set to PHAssetSourceTypeNone the asset source types included in the fetch results are inferred from the type of query performed (see PHAsset fetchAssetsWithOptions:)
+@property (nonatomic, assign) PHAssetSourceType includeAssetSourceTypes NS_AVAILABLE(10_13, 9_0);
+
+// Limits the maximum number of objects returned in the fetch result, a value of 0 means no limit.  Defaults to 0.
+@property (nonatomic, assign, readwrite) NSUInteger fetchLimit NS_AVAILABLE(10_13, 9_0);
+
+// Whether the owner of this object is interested in incremental change details for the results of this fetch (see PHChange)
+// Defaults to YES
+@property (nonatomic, assign) BOOL wantsIncrementalChangeDetails;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Photos.framework/Headers/PHFetchResult.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PHFetchResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Photos.framework/Headers/PHFetchResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PHFetchResult.h	2017-05-23 21:55:49.000000000 -0400
@@ -0,0 +1,39 @@
+//
+//  PHFetchResult.h
+//  Photos
+//
+//  Copyright © 2017 Apple, Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <Photos/PhotosTypes.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+// Accessing fetched results (fetches objects from the backing store in chunks on demand rather than all at once)
+// Fetched objects will be kept in a cache and purged under memory pressure
+NS_CLASS_AVAILABLE(10_13, 8_0) @interface PHFetchResult<ObjectType> : NSObject <NSCopying, NSFastEnumeration>
+
+@property (readonly) NSUInteger count;
+- (ObjectType)objectAtIndex:(NSUInteger)index;
+- (ObjectType)objectAtIndexedSubscript:(NSUInteger)idx;
+
+- (BOOL)containsObject:(ObjectType)anObject;
+
+- (NSUInteger)indexOfObject:(ObjectType)anObject;
+- (NSUInteger)indexOfObject:(ObjectType)anObject inRange:(NSRange)range;
+
+@property (nonatomic, readonly, nullable) ObjectType firstObject;
+@property (nonatomic, readonly, nullable) ObjectType lastObject;
+
+- (NSArray<ObjectType> *)objectsAtIndexes:(NSIndexSet *)indexes;
+
+- (void)enumerateObjectsUsingBlock:(void (^)(ObjectType obj, NSUInteger idx, BOOL *stop))block;
+- (void)enumerateObjectsWithOptions:(NSEnumerationOptions)opts usingBlock:(void (^)(ObjectType obj, NSUInteger idx, BOOL *stop))block;
+- (void)enumerateObjectsAtIndexes:(NSIndexSet *)s options:(NSEnumerationOptions)opts usingBlock:(void (^)(ObjectType obj, NSUInteger idx, BOOL *stop))block;
+
+- (NSUInteger)countOfAssetsWithMediaType:(PHAssetMediaType)mediaType;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Photos.framework/Headers/PHImageManager.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PHImageManager.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Photos.framework/Headers/PHImageManager.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PHImageManager.h	2017-05-23 21:55:49.000000000 -0400
@@ -0,0 +1,101 @@
+//
+//  PHImageManager.h
+//  Photos
+//
+//  Copyright © 2017 Apple, Inc. All rights reserved.
+//
+
+#import <AppKit/AppKit.h>
+#import <Photos/PhotosTypes.h>
+
+@class PHAsset;
+
+NS_ASSUME_NONNULL_BEGIN
+
+#pragma mark - PHImageRequestOptions - Configuration
+
+typedef NS_ENUM(NSInteger, PHImageRequestOptionsVersion) {
+    PHImageRequestOptionsVersionCurrent = 0, // version with edits (aka adjustments) rendered or unadjusted version if there is no edits
+    PHImageRequestOptionsVersionUnadjusted, // original version without any adjustments
+    PHImageRequestOptionsVersionOriginal // original version, in the case of a combined format the highest fidelity format will be returned (e.g. RAW for a RAW+JPG source image)
+} NS_ENUM_AVAILABLE(10_13, 8_0);
+
+typedef NS_ENUM(NSInteger, PHImageRequestOptionsDeliveryMode) {
+    PHImageRequestOptionsDeliveryModeOpportunistic = 0, // client may get several image results when the call is asynchronous or will get one result when the call is synchronous
+    PHImageRequestOptionsDeliveryModeHighQualityFormat = 1, // client will get one result only and it will be as asked or better than asked (sync requests are automatically processed this way regardless of the specified mode)
+    PHImageRequestOptionsDeliveryModeFastFormat = 2 // client will get one result only and it may be degraded
+} NS_ENUM_AVAILABLE(10_13, 8_0);
+
+typedef NS_ENUM(NSInteger, PHImageRequestOptionsResizeMode) {
+    PHImageRequestOptionsResizeModeNone = 0, // no resize
+    PHImageRequestOptionsResizeModeFast, // use targetSize as a hint for optimal decoding when the source image is a compressed format (i.e. subsampling), the delivered image may be larger than targetSize
+    PHImageRequestOptionsResizeModeExact, // same as above but also guarantees the delivered image is exactly targetSize (must be set when a normalizedCropRect is specified)
+} NS_ENUM_AVAILABLE(10_13, 8_0);
+
+// Progress handler, called in an arbitrary serial queue. Only called when the data is not available locally and is retrieved from iCloud.
+typedef void (^PHAssetImageProgressHandler)(double progress, NSError *__nullable error, BOOL *stop, NSDictionary *__nullable info) NS_AVAILABLE(10_13, 8_0);
+
+NS_CLASS_AVAILABLE(10_13, 8_0) @interface PHImageRequestOptions : NSObject <NSCopying>
+
+@property (nonatomic, assign) PHImageRequestOptionsVersion version; // version
+@property (nonatomic, assign) PHImageRequestOptionsDeliveryMode deliveryMode; // delivery mode. Defaults to PHImageRequestOptionsDeliveryModeOpportunistic
+@property (nonatomic, assign) PHImageRequestOptionsResizeMode resizeMode; // resize mode. Does not apply when size is PHImageManagerMaximumSize. Defaults to PHImageRequestOptionsResizeModeNone (or no resize)
+@property (nonatomic, assign) CGRect normalizedCropRect; // specify crop rectangle in unit coordinates of the original image, such as a face. Defaults to CGRectZero (not applicable)
+@property (nonatomic, assign, getter=isNetworkAccessAllowed) BOOL networkAccessAllowed; // if necessary will download the image from iCloud (client can monitor or cancel using progressHandler). Defaults to NO (see start/stopCachingImagesForAssets)
+@property (nonatomic, assign, getter=isSynchronous) BOOL synchronous; // return only a single result, blocking until available (or failure). Defaults to NO
+@property (nonatomic, copy, nullable) PHAssetImageProgressHandler progressHandler; // provide caller a way to be told how much progress has been made prior to delivering the data when it comes from iCloud. Defaults to nil, shall be set by caller
+
+@end
+
+#pragma mark - PHImageManager - Fetching
+
+// Uniquely identify a cancellable async request
+typedef int32_t PHImageRequestID NS_AVAILABLE(10_13, 8_0);
+static const PHImageRequestID PHInvalidImageRequestID = 0;
+
+// Size to pass when requesting the original image or the largest rendered image available (resizeMode will be ignored)
+extern CGSize const PHImageManagerMaximumSize NS_AVAILABLE(10_13, 8_0);
+
+// Result's handler info dictionary keys
+extern NSString *const PHImageResultIsInCloudKey NS_AVAILABLE(10_13, 8_0); // key (NSNumber): result is in iCloud, meaning a new request will need to get issued (with networkAccessAllowed set) to get the result
+extern NSString *const PHImageResultIsDegradedKey NS_AVAILABLE(10_13, 8_0); // key (NSNumber): result  is a degraded image (only with async requests), meaning other images will be sent unless the request is cancelled in the meanwhile (note that the other request may fail if, for example, data is not available locally and networkAccessAllowed was not specified)
+extern NSString *const PHImageResultRequestIDKey NS_AVAILABLE(10_13, 8_0); // key (NSNumber): Request ID of the request for this result
+extern NSString *const PHImageCancelledKey NS_AVAILABLE(10_13, 8_0); // key (NSNumber): result is not available because the request was cancelled
+extern NSString *const PHImageErrorKey NS_AVAILABLE(10_13, 8_0); // key (NSError): NSFileManager or iCloud Photo Library errors
+
+
+NS_CLASS_AVAILABLE(10_13, 8_0) @interface PHImageManager : NSObject
+
++ (PHImageManager *)defaultManager;
+
+/**
+ @abstract Request an image representation for the specified asset.
+ @param asset The asset whose image data is to be loaded.
+ @param targetSize The target size of image to be returned.
+ @param contentMode An option for how to fit the image to the aspect ratio of the requested size.
+     If the asset's aspect ratio does not match that of the given targetSize, contentMode determines how the image will be resized.
+       PHImageContentModeAspectFit: Fit the asked size by maintaining the aspect ratio, the delivered image may not necessarily be the asked targetSize (see PHImageRequestOptionsDeliveryMode and PHImageRequestOptionsResizeMode)
+       PHImageContentModeAspectFill: Fill the asked size, some portion of the content may be clipped, the delivered image may not necessarily be the asked targetSize (see PHImageRequestOptionsDeliveryMode and PHImageRequestOptionsResizeMode)
+       PHImageContentModeDefault: Use PHImageContentModeDefault when size is PHImageManagerMaximumSize (though no scaling/cropping will be done on the result)
+ @param options Options specifying how Photos should handle the request, format the requested image, and notify your app of progress or errors.
+     If -[PHImageRequestOptions isSynchronous] returns NO (or options is nil), resultHandler may be called 1 or more times. Typically in this case, resultHandler will be called asynchronously on the main thread with the requested results. However, if deliveryMode = PHImageRequestOptionsDeliveryModeOpportunistic, resultHandler may be called synchronously on the calling thread if any image data is immediately available. If the image data returned in this first pass is of insufficient quality, resultHandler will be called again, asychronously on the main thread at a later time with the "correct" results. If the request is cancelled, resultHandler may not be called at all.
+     If -[PHImageRequestOptions isSynchronous] returns YES, resultHandler will be called exactly once, synchronously and on the calling thread. Synchronous requests cannot be cancelled.
+ @param resultHandler A block that is called one or more times either synchronously on the current thread or asynchronously on the main thread depending on the options specified in the PHImageRequestOptions options parameter.
+ @return A numeric identifier for the request. If you need to cancel the request before it completes, pass this identifier to the cancelImageRequest: method.
+ */
+- (PHImageRequestID)requestImageForAsset:(PHAsset *)asset targetSize:(CGSize)targetSize contentMode:(PHImageContentMode)contentMode options:(nullable PHImageRequestOptions *)options resultHandler:(void (^)(NSImage *__nullable result, NSDictionary *__nullable info))resultHandler;
+
+/**
+ @abstract Request largest represented image as data bytes for the specified asset.
+ @param asset The asset whose image data is to be loaded.
+ @param options Options specifying how Photos should handle the request, format the requested image, and notify your app of progress or errors.
+      If PHImageRequestOptionsVersionCurrent is requested and the asset has adjustments then the largest rendered image data is returned. In all other cases then the original image data is returned.
+ @param resultHandler A block that is called exactly once either synchronously on the current thread or asynchronously on the main thread depending on the synchronous option specified in the PHImageRequestOptions options parameter (deliveryMode is ignored).
+ */
+- (PHImageRequestID)requestImageDataForAsset:(PHAsset *)asset options:(nullable PHImageRequestOptions *)options resultHandler:(void(^)(NSData *__nullable imageData, NSString *__nullable dataUTI, CGImagePropertyOrientation orientation, NSDictionary *__nullable info))resultHandler;
+
+- (void)cancelImageRequest:(PHImageRequestID)requestID;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Photos.framework/Headers/PHObject.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PHObject.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Photos.framework/Headers/PHObject.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PHObject.h	2017-05-23 21:55:49.000000000 -0400
@@ -0,0 +1,22 @@
+//
+//  PHObject.h
+//  Photos
+//
+//  Copyright © 2017 Apple, Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class PHPhotoLibrary;
+
+
+NS_CLASS_AVAILABLE(10_13, 8_0) @interface PHObject : NSObject <NSCopying>
+
+// Returns an identifier which persistently identifies the object on a given device
+@property (nonatomic, copy, readonly) NSString *localIdentifier;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Photos.framework/Headers/PHPhotoLibrary.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PHPhotoLibrary.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Photos.framework/Headers/PHPhotoLibrary.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PHPhotoLibrary.h	2017-05-23 21:55:49.000000000 -0400
@@ -0,0 +1,55 @@
+//
+//  PHPhotoLibrary.h
+//  Photos
+//
+//  Copyright © 2017 Apple, Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class PHChange;
+
+typedef NS_ENUM(NSInteger, PHAuthorizationStatus) {
+    PHAuthorizationStatusNotDetermined = 0, // User has not yet made a choice with regards to this application
+    PHAuthorizationStatusRestricted,        // This application is not authorized to access photo data.
+    // The user cannot change this application’s status, possibly due to active restrictions
+    //   such as parental controls being in place.
+    PHAuthorizationStatusDenied,            // User has explicitly denied this application access to photos data.
+    PHAuthorizationStatusAuthorized         // User has authorized this application to access photos data.
+} NS_AVAILABLE(10_13, 8_0);
+
+
+NS_CLASS_AVAILABLE(10_13, 8_0) @protocol PHPhotoLibraryChangeObserver <NSObject>
+// This callback is invoked on an arbitrary serial queue. If you need this to be handled on a specific queue, you should redispatch appropriately
+- (void)photoLibraryDidChange:(PHChange *)changeInstance;
+
+@end
+
+/*!
+ @class        PHPhotoLibrary
+ @abstract     A PHPhotoLibrary provides access to the metadata and image data for the photos, videos and related content in the user's photo library, including content from the Camera Roll, iCloud Shared, Photo Stream, imported, and synced from iTunes.
+ @discussion   ...
+ */
+NS_CLASS_AVAILABLE(10_13, 8_0) @interface PHPhotoLibrary : NSObject
+
++ (PHAuthorizationStatus)authorizationStatus;
++ (void)requestAuthorization:(void(^)(PHAuthorizationStatus status))handler;
+
+#pragma mark - Applying Changes
+
+// handlers are invoked on an arbitrary serial queue
+// Nesting change requests will throw an exception
+- (void)performChanges:(dispatch_block_t)changeBlock completionHandler:(nullable void(^)(BOOL success, NSError *__nullable error))completionHandler;
+- (BOOL)performChangesAndWait:(dispatch_block_t)changeBlock error:(NSError *__autoreleasing *)error;
+
+
+#pragma mark - Change Handling
+
+- (void)registerChangeObserver:(id<PHPhotoLibraryChangeObserver>)observer;
+- (void)unregisterChangeObserver:(id<PHPhotoLibraryChangeObserver>)observer;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Photos.framework/Headers/PHProject.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PHProject.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Photos.framework/Headers/PHProject.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PHProject.h	2017-05-23 21:55:49.000000000 -0400
@@ -0,0 +1,19 @@
+//
+//  PHProject.h
+//  Photos
+//
+//  Copyright © 2017 Apple, Inc. All rights reserved.
+//
+
+#import <Photos/PHCollection.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE(10_13, NA)
+@interface PHProject : PHAssetCollection
+
+@property (nonatomic, readonly) NSData *projectExtensionData;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Photos.framework/Headers/PHProjectChangeRequest.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PHProjectChangeRequest.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Photos.framework/Headers/PHProjectChangeRequest.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PHProjectChangeRequest.h	2017-05-23 21:55:49.000000000 -0400
@@ -0,0 +1,32 @@
+//
+//  PHProjectChangeRequest.h
+//  Photos
+//
+//  Copyright © 2017 Apple, Inc. All rights reserved.
+//
+
+@class PHProject;
+@class PHAsset;
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE(10_13, NA)
+@interface PHProjectChangeRequest : NSObject
+
+- (instancetype)initWithProject:(PHProject *)project;
+
+@property (nonatomic, copy, readwrite) NSString *title;
+
+/**
+ The projectExtensionData property is intended for storage of compressed, project specific data
+ only. Do not include things like rasterized images that can be locally cached in this data. The
+ total size of stored data is limited to 1 MB. Attempting to store more data than allowed will result
+ in an error.
+ */
+@property (nonatomic, copy, readwrite) NSData *projectExtensionData;
+
+- (void)setKeyAsset:(PHAsset * _Nullable)keyAsset;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Photos.framework/Headers/Photos.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/Photos.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Photos.framework/Headers/Photos.h	2016-10-10 21:16:08.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/Photos.h	2017-05-23 21:55:49.000000000 -0400
@@ -2,14 +2,27 @@
 //  Photos.h
 //  Photos
 //
-//  Copyright (c) 2015 Apple Inc. All rights reserved.
+//  Copyright (c) 2017 Apple Inc. All rights reserved.
 //
 
-#import <Foundation/Foundation.h>
-
+#import <Photos/PHPhotoLibrary.h>
 #import <Photos/PhotosTypes.h>
-#import <Photos/PHContentEditingInput.h>
-#import <Photos/PHContentEditingOutput.h>
-#import <Photos/PHAdjustmentData.h>
+
+#import <Photos/PHAsset.h>
 #import <Photos/PHLivePhoto.h>
+
+#import <Photos/PHFetchOptions.h>
+#import <Photos/PHFetchResult.h>
+
 #import <Photos/PHLivePhotoEditingContext.h>
+
+#import <Photos/PHImageManager.h>
+
+#import <Photos/PHAdjustmentData.h>
+#import <Photos/PHContentEditingInput.h>
+#import <Photos/PHContentEditingOutput.h>
+
+#import <Photos/PHCloudIdentifier.h>
+
+#import <Photos/PHProject.h>
+#import <Photos/PHProjectChangeRequest.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Photos.framework/Headers/PhotosTypes.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PhotosTypes.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Photos.framework/Headers/PhotosTypes.h	2016-11-08 00:47:26.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PhotosTypes.h	2017-05-23 21:55:49.000000000 -0400
@@ -2,7 +2,7 @@
 //  PhotosTypes.h
 //  Photos
 //
-//  Copyright (c) 2014 Apple Inc. All rights reserved.
+//  Copyright (c) 2017 Apple Inc. All rights reserved.
 //
 
 #ifndef Photos_PhotosTypes_h
@@ -66,7 +66,7 @@
     PHAssetCollectionSubtypeAlbumSyncedEvent     = 3,
     PHAssetCollectionSubtypeAlbumSyncedFaces     = 4,
     PHAssetCollectionSubtypeAlbumSyncedAlbum     = 5,
-    PHAssetCollectionSubtypeAlbumImported        = 6,
+    PHAssetCollectionSubtypeAlbumImportHistory   = 6,
     
     // PHAssetCollectionTypeAlbum shared subtypes
     PHAssetCollectionSubtypeAlbumMyPhotoStream   = 100,
@@ -85,6 +85,8 @@
     PHAssetCollectionSubtypeSmartAlbumUserLibrary = 209,
     PHAssetCollectionSubtypeSmartAlbumSelfPortraits NS_AVAILABLE(10_11, 9_0) = 210,
     PHAssetCollectionSubtypeSmartAlbumScreenshots NS_AVAILABLE(10_11, 9_0) = 211,
+    PHAssetCollectionSubtypeSmartAlbumDepthEffect NS_AVAILABLE(10_13, 10_2) = 212,
+    PHAssetCollectionSubtypeSmartAlbumLivePhotos NS_AVAILABLE(10_13, 10_3) = 213,
     
     // Used for fetching, if you don't care about the exact subtype
     PHAssetCollectionSubtypeAny = NSIntegerMax
@@ -98,6 +100,15 @@
     PHAssetEditOperationProperties = 3,
 } NS_AVAILABLE(10_11, 8_0);
 
+typedef NS_ENUM(NSInteger, PHAssetPlaybackStyle) {
+    PHAssetPlaybackStyleUnsupported     = 0,
+    PHAssetPlaybackStyleImage           = 1,
+    PHAssetPlaybackStyleImageAnimated   = 2,
+    PHAssetPlaybackStyleLivePhoto       = 3,
+    PHAssetPlaybackStyleVideo           = 4,
+    PHAssetPlaybackStyleVideoLooping    = 5,
+} NS_ENUM_AVAILABLE(10_13, 11_0) NS_SWIFT_NAME(PHAsset.PlaybackStyle);
+
 typedef NS_ENUM(NSInteger, PHAssetMediaType) {
     PHAssetMediaTypeUnknown = 0,
     PHAssetMediaTypeImage   = 1,

```