#MediaLibrary.framework
https://github.com/xamarin/xamarin-macios/pull/6404

``` diff
diff -ruN /tmp/62023-8627/MediaLibrary.framework/Headers/MLMediaTypes.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaTypes.h
--- /tmp/62023-8627/MediaLibrary.framework/Headers/MLMediaTypes.h	2019-06-17 14:07:22.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaTypes.h	2019-06-08 19:00:27.000000000 -0400
@@ -52,12 +52,12 @@
 extern NSString* const MLPhotosFolderTypeIdentifier NS_AVAILABLE_MAC(10_10);
 extern NSString* const MLPhotosSmartAlbumTypeIdentifier NS_AVAILABLE_MAC(10_10);
 extern NSString* const MLPhotosPublishedAlbumTypeIdentifier NS_AVAILABLE_MAC(10_10);
-extern NSString* const MLPhotosAllMomentsGroupTypeIdentifier NS_AVAILABLE_MAC(10_10);
-extern NSString* const MLPhotosMomentGroupTypeIdentifier NS_AVAILABLE_MAC(10_10);
-extern NSString* const MLPhotosAllCollectionsGroupTypeIdentifier NS_AVAILABLE_MAC(10_10);
-extern NSString* const MLPhotosCollectionGroupTypeIdentifier NS_AVAILABLE_MAC(10_10);
-extern NSString* const MLPhotosAllYearsGroupTypeIdentifier NS_AVAILABLE_MAC(10_10);
-extern NSString* const MLPhotosYearGroupTypeIdentifier NS_AVAILABLE_MAC(10_10);
+extern NSString* const MLPhotosAllMomentsGroupTypeIdentifier API_DEPRECATED("No longer supported", macos(10.10, 10.15));
+extern NSString* const MLPhotosMomentGroupTypeIdentifier API_DEPRECATED("No longer supported", macos(10.10, 10.15));
+extern NSString* const MLPhotosAllCollectionsGroupTypeIdentifier API_DEPRECATED("No longer supported", macos(10.10, 10.15));
+extern NSString* const MLPhotosCollectionGroupTypeIdentifier API_DEPRECATED("No longer supported", macos(10.10, 10.15));
+extern NSString* const MLPhotosAllYearsGroupTypeIdentifier API_DEPRECATED("No longer supported", macos(10.10, 10.15));
+extern NSString* const MLPhotosYearGroupTypeIdentifier API_DEPRECATED("No longer supported", macos(10.10, 10.15));
 extern NSString* const MLPhotosLastImportGroupTypeIdentifier NS_AVAILABLE_MAC(10_10);
 extern NSString* const MLPhotosMyPhotoStreamTypeIdentifier NS_AVAILABLE_MAC(10_10);
 extern NSString* const MLPhotosSharedPhotoStreamTypeIdentifier NS_AVAILABLE_MAC(10_10);

```