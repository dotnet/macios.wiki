#Photos.framework
https://github.com/xamarin/xamarin-macios/pull/6521

``` diff
diff -ruN /tmp/67513-15552/Photos.framework/Headers/PHCloudIdentifier.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHCloudIdentifier.h
--- /tmp/67513-15552/Photos.framework/Headers/PHCloudIdentifier.h	2019-06-17 14:08:04.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHCloudIdentifier.h	2019-06-13 23:53:36.000000000 -0400
@@ -9,9 +9,9 @@
 
 NS_ASSUME_NONNULL_BEGIN
 API_AVAILABLE_BEGIN(macos(10.13))
-#ifdef __APPLE_BLEACH_SDK__
+
 API_UNAVAILABLE_BEGIN(ios, tvos, uikitformac)
-#endif
+
 
 OS_EXPORT
 @interface PHCloudIdentifier : NSObject <NSSecureCoding>
@@ -36,8 +36,8 @@
 /// If the local object cannot be resolved from a global identifier, PHLocalIdentifierNotFound is provided in that array slot.
 extern NSString * const PHLocalIdentifierNotFound;
 
-#ifdef __APPLE_BLEACH_SDK__
+
 API_UNAVAILABLE_END
-#endif
+
 API_AVAILABLE_END
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/67513-15552/Photos.framework/Headers/PHCollection.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHCollection.h
--- /tmp/67513-15552/Photos.framework/Headers/PHCollection.h	2019-06-17 14:08:04.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHCollection.h	2019-06-12 22:16:29.000000000 -0400
@@ -67,10 +67,12 @@
 + (PHFetchResult<PHAssetCollection *> *)fetchAssetCollectionsWithALAssetGroupURLs:(NSArray<NSURL *> *)assetGroupURLs options:(nullable PHFetchOptions *)options;
 
 
-#pragma mark - Fetching moment asset collections
+#pragma mark - Fetching moment asset collections (Deprecated)
+
+
++ (PHFetchResult<PHAssetCollection *> *)fetchMomentsInMomentList:(PHCollectionList *)momentList options:(nullable PHFetchOptions *)options API_DEPRECATED("Will be removed in a future release", ios(8, 13), tvos(10, 13)) API_UNAVAILABLE(macos);
++ (PHFetchResult<PHAssetCollection *> *)fetchMomentsWithOptions:(nullable PHFetchOptions *)options API_DEPRECATED("Will be removed in a future release", ios(8, 13), tvos(10, 13)) API_UNAVAILABLE(macos);
 
-+ (PHFetchResult<PHAssetCollection *> *)fetchMomentsInMomentList:(PHCollectionList *)momentList options:(nullable PHFetchOptions *)options;
-+ (PHFetchResult<PHAssetCollection *> *)fetchMomentsWithOptions:(nullable PHFetchOptions *)options;
 
 
 #pragma mark - Transient asset collections
@@ -109,10 +111,12 @@
 + (PHFetchResult<PHCollectionList *> *)fetchCollectionListsWithType:(PHCollectionListType)collectionListType subtype:(PHCollectionListSubtype)subtype options:(nullable PHFetchOptions *)options;
 
 
-#pragma mark - Fetching moment collection lists
+#pragma mark - Fetching moment collection lists (Deprecated)
+
+
++ (PHFetchResult<PHCollectionList *> *)fetchMomentListsWithSubtype:(PHCollectionListSubtype)momentListSubtype containingMoment:(PHAssetCollection *)moment options:(nullable PHFetchOptions *)options API_DEPRECATED("Will be removed in a future release", ios(8, 13), tvos(10, 13)) API_UNAVAILABLE(macos);
++ (PHFetchResult<PHCollectionList *> *)fetchMomentListsWithSubtype:(PHCollectionListSubtype)momentListSubtype options:(nullable PHFetchOptions *)options API_DEPRECATED("Will be removed in a future release", ios(8, 13), tvos(10, 13)) API_UNAVAILABLE(macos);
 
-+ (PHFetchResult<PHCollectionList *> *)fetchMomentListsWithSubtype:(PHCollectionListSubtype)momentListSubtype containingMoment:(PHAssetCollection *)moment options:(nullable PHFetchOptions *)options;
-+ (PHFetchResult<PHCollectionList *> *)fetchMomentListsWithSubtype:(PHCollectionListSubtype)momentListSubtype options:(nullable PHFetchOptions *)options;
 
 
 #pragma mark - Transient collection lists
diff -ruN /tmp/67513-15552/Photos.framework/Headers/PHProject.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHProject.h
--- /tmp/67513-15552/Photos.framework/Headers/PHProject.h	2019-06-17 14:08:04.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHProject.h	2019-06-13 23:53:36.000000000 -0400
@@ -10,9 +10,9 @@
 
 NS_ASSUME_NONNULL_BEGIN
 API_AVAILABLE_BEGIN(macos(10.13))
-#ifdef __APPLE_BLEACH_SDK__
+
 API_UNAVAILABLE_BEGIN(ios, tvos, uikitformac)
-#endif
+
 
 OS_EXPORT
 @interface PHProject : PHAssetCollection
@@ -27,8 +27,8 @@
 
 @end
 
-#ifdef __APPLE_BLEACH_SDK__
+
 API_UNAVAILABLE_END
-#endif
+
 API_AVAILABLE_END
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/67513-15552/Photos.framework/Headers/PHProjectChangeRequest.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHProjectChangeRequest.h
--- /tmp/67513-15552/Photos.framework/Headers/PHProjectChangeRequest.h	2019-06-17 14:08:04.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHProjectChangeRequest.h	2019-06-13 23:53:36.000000000 -0400
@@ -14,9 +14,9 @@
 
 NS_ASSUME_NONNULL_BEGIN
 API_AVAILABLE_BEGIN(macos(10.13))
-#ifdef __APPLE_BLEACH_SDK__
+
 API_UNAVAILABLE_BEGIN(ios, tvos, uikitformac)
-#endif
+
 
 OS_EXPORT
 @interface PHProjectChangeRequest : PHChangeRequest
@@ -58,8 +58,8 @@
 
 @end
 
-#ifdef __APPLE_BLEACH_SDK__
+
 API_UNAVAILABLE_END
-#endif
+
 API_AVAILABLE_END
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/67513-15552/Photos.framework/Headers/PhotosTypes.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PhotosTypes.h
--- /tmp/67513-15552/Photos.framework/Headers/PhotosTypes.h	2019-06-17 14:08:04.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PhotosTypes.h	2019-06-13 23:52:38.000000000 -0400
@@ -21,7 +21,9 @@
 };
 
 typedef NS_ENUM(NSInteger, PHCollectionListType) {
-    PHCollectionListTypeMomentList    = 1,
+
+    PHCollectionListTypeMomentList    API_DEPRECATED("Will be removed in a future release", ios(8, 13), tvos(10, 13)) API_UNAVAILABLE(macos) = 1,
+
     PHCollectionListTypeFolder        = 2,
     PHCollectionListTypeSmartFolder   = 3,
 };
@@ -29,9 +31,10 @@
 typedef NS_ENUM(NSInteger, PHCollectionListSubtype) {
     
     // PHCollectionListTypeMomentList subtypes
-    PHCollectionListSubtypeMomentListCluster    = 1,
-    PHCollectionListSubtypeMomentListYear       = 2,
-    
+
+    PHCollectionListSubtypeMomentListCluster    API_DEPRECATED("Will be removed in a future release", ios(8, 13), tvos(10, 13)) API_UNAVAILABLE(macos) = 1,
+    PHCollectionListSubtypeMomentListYear       API_DEPRECATED("Will be removed in a future release", ios(8, 13), tvos(10, 13)) API_UNAVAILABLE(macos) = 2,
+
     // PHCollectionListTypeFolder subtypes
     PHCollectionListSubtypeRegularFolder        = 100,
     
@@ -60,7 +63,9 @@
 typedef NS_ENUM(NSInteger, PHAssetCollectionType) {
     PHAssetCollectionTypeAlbum      = 1,
     PHAssetCollectionTypeSmartAlbum = 2,
-    PHAssetCollectionTypeMoment     = 3,
+
+    PHAssetCollectionTypeMoment     API_DEPRECATED("Will be removed in a future release", ios(8, 13), tvos(10, 13)) API_UNAVAILABLE(macos) = 3,
+
 };
 
 typedef NS_ENUM(NSInteger, PHAssetCollectionSubtype) {
@@ -164,6 +169,7 @@
     PHAssetResourceTypePairedVideo API_AVAILABLE(ios(9.1)) = 9,
     PHAssetResourceTypeFullSizePairedVideo API_AVAILABLE(macos(10.15), ios(10)) = 10,
     PHAssetResourceTypeAdjustmentBasePairedVideo API_AVAILABLE(macos(10.15), ios(10)) = 11,
+    PHAssetResourceTypeAdjustmentBaseVideo API_AVAILABLE(macos(10.15), ios(13)) = 12,
 } API_AVAILABLE(ios(9));
 
 API_AVAILABLE_END

```