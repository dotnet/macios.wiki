#AssetsLibrary.framework
## mandel

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AssetsLibrary.framework/Headers/ALAsset.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AssetsLibrary.framework/Headers/ALAsset.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AssetsLibrary.framework/Headers/ALAsset.h	2020-05-02 22:38:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AssetsLibrary.framework/Headers/ALAsset.h	2020-06-12 00:59:10.000000000 -0400
@@ -15,77 +15,73 @@
 #import <AssetsLibrary/ALAssetsLibrary.h>
 #import <CoreGraphics/CoreGraphics.h>
 
-#if __IPHONE_4_0 <= __IPHONE_OS_VERSION_MAX_ALLOWED
-
-extern NSString *const ALErrorInvalidProperty NS_DEPRECATED_IOS(4_0, 9_0, "Use PHAsset class properties from the Photos framework instead");
+extern NSString *const ALErrorInvalidProperty AL_DEPRECATED(4, "Use PHAsset class properties from the Photos framework instead");
 
 // Properties
-extern NSString *const ALAssetPropertyType NS_DEPRECATED_IOS(4_0, 9_0, "Use the mediaType property on a PHAsset from the Photos framework instead");             // An NSString that encodes the type of asset. One of ALAssetTypePhoto, ALAssetTypeVideo or ALAssetTypeUnknown.
-extern NSString *const ALAssetPropertyLocation NS_DEPRECATED_IOS(4_0, 9_0, "Use the location property on a PHAsset from the Photos framework instead");         // CLLocation object with the location information of the asset. Only available if location services are enabled for the caller.
-extern NSString *const ALAssetPropertyDuration NS_DEPRECATED_IOS(4_0, 9_0, "Use the duration property on a PHAsset from the Photos framework instead");         // Play time duration of a video asset expressed as a double wrapped in an NSNumber. For photos, kALErrorInvalidProperty is returned.
-extern NSString *const ALAssetPropertyOrientation NS_DEPRECATED_IOS(4_0, 9_0, "Use the orientation of the UIImage returned for a PHAsset via the PHImageManager from the Photos framework instead");      // NSNumber containing an asset's orientation as defined by ALAssetOrientation.
-extern NSString *const ALAssetPropertyDate NS_DEPRECATED_IOS(4_0, 9_0, "Use the creationDate property on a PHAsset from the Photos framework instead");             // An NSDate with the asset's creation date.
+extern NSString *const ALAssetPropertyType AL_DEPRECATED(4, "Use the mediaType property on a PHAsset from the Photos framework instead");             // An NSString that encodes the type of asset. One of ALAssetTypePhoto, ALAssetTypeVideo or ALAssetTypeUnknown.
+extern NSString *const ALAssetPropertyLocation AL_DEPRECATED(4, "Use the location property on a PHAsset from the Photos framework instead");         // CLLocation object with the location information of the asset. Only available if location services are enabled for the caller.
+extern NSString *const ALAssetPropertyDuration AL_DEPRECATED(4, "Use the duration property on a PHAsset from the Photos framework instead");         // Play time duration of a video asset expressed as a double wrapped in an NSNumber. For photos, kALErrorInvalidProperty is returned.
+extern NSString *const ALAssetPropertyOrientation AL_DEPRECATED(4, "Use the orientation of the UIImage returned for a PHAsset via the PHImageManager from the Photos framework instead");      // NSNumber containing an asset's orientation as defined by ALAssetOrientation.
+extern NSString *const ALAssetPropertyDate AL_DEPRECATED(4, "Use the creationDate property on a PHAsset from the Photos framework instead");             // An NSDate with the asset's creation date.
 
 // Properties related to multiple photo representations
-extern NSString *const ALAssetPropertyRepresentations NS_DEPRECATED_IOS(4_0, 9_0, "Use PHImageRequestOptions with the PHImageManager from the Photos framework instead");  // Array with all the representations available for a given asset (e.g. RAW, JPEG). It is expressed as UTIs.
-extern NSString *const ALAssetPropertyURLs NS_DEPRECATED_IOS(4_0, 9_0, "Use PHImageRequestOptions with the PHImageManager from the Photos framework instead");             // Dictionary that maps asset representation UTIs to URLs that uniquely identify the asset.
-extern NSString *const ALAssetPropertyAssetURL NS_DEPRECATED_IOS(4_0, 9_0, "Use the localIdentifier property on a PHAsset (or to lookup PHAssets by a previously known ALAssetPropertyAssetURL use fetchAssetsWithALAssetURLs:options:) from the Photos framework instead");         // An NSURL that uniquely identifies the asset
+extern NSString *const ALAssetPropertyRepresentations AL_DEPRECATED(4, "Use PHImageRequestOptions with the PHImageManager from the Photos framework instead");  // Array with all the representations available for a given asset (e.g. RAW, JPEG). It is expressed as UTIs.
+extern NSString *const ALAssetPropertyURLs AL_DEPRECATED(4, "Use PHImageRequestOptions with the PHImageManager from the Photos framework instead");             // Dictionary that maps asset representation UTIs to URLs that uniquely identify the asset.
+extern NSString *const ALAssetPropertyAssetURL AL_DEPRECATED(4, "Use the localIdentifier property on a PHAsset (or to lookup PHAssets by a previously known ALAssetPropertyAssetURL use fetchAssetsWithALAssetURLs:options:) from the Photos framework instead");         // An NSURL that uniquely identifies the asset
 
 // Asset types
-extern NSString *const ALAssetTypePhoto NS_DEPRECATED_IOS(4_0, 9_0, "Use PHAssetMediaTypeImage from the Photos framework instead");                // The asset is a photo
-extern NSString *const ALAssetTypeVideo NS_DEPRECATED_IOS(4_0, 9_0, "Use PHAssetMediaTypeVideo from the Photos framework instead");                // The asset is a video
-extern NSString *const ALAssetTypeUnknown NS_DEPRECATED_IOS(4_0, 9_0, "Use PHAssetMediaTypeAudio for audio or PHAssetMediaTypeUnknown for unknown media types from the Photos framework instead");              // The asset's type cannot be determined. It could be a sound file, a video or photo file that we don't know about, or something else. This is possible only for assets imported from a camera onto the device.
+extern NSString *const ALAssetTypePhoto AL_DEPRECATED(4, "Use PHAssetMediaTypeImage from the Photos framework instead");                // The asset is a photo
+extern NSString *const ALAssetTypeVideo AL_DEPRECATED(4, "Use PHAssetMediaTypeVideo from the Photos framework instead");                // The asset is a video
+extern NSString *const ALAssetTypeUnknown AL_DEPRECATED(4, "Use PHAssetMediaTypeAudio for audio or PHAssetMediaTypeUnknown for unknown media types from the Photos framework instead");              // The asset's type cannot be determined. It could be a sound file, a video or photo file that we don't know about, or something else. This is possible only for assets imported from a camera onto the device.
 
 @class ALAssetRepresentation;
 
-NS_CLASS_DEPRECATED_IOS(4_0, 9_0, "Use PHAsset from the Photos framework instead")
+OS_EXPORT AL_DEPRECATED(4, "Use PHAsset from the Photos framework instead")
 @interface ALAsset : NSObject {
 @package
     id _internal;
 }
 
 // Returns the value for a given property (as defined above). Calling it with an invalid property returns a ALErrorInvalidProperty error.
-- (id)valueForProperty:(NSString *)property NS_DEPRECATED_IOS(4_0, 9_0, "Use PHAsset class properties from the Photos framework instead");
+- (id)valueForProperty:(NSString *)property AL_DEPRECATED(4, "Use PHAsset class properties from the Photos framework instead");
 
 // Returns an ALAssetRepresentation object for the default representation of the ALAsset
-- (ALAssetRepresentation *)defaultRepresentation NS_DEPRECATED_IOS(4_0, 9_0, "Use PHImageRequestOptions with the PHImageManager from the Photos framework instead");
+- (ALAssetRepresentation *)defaultRepresentation AL_DEPRECATED(4, "Use PHImageRequestOptions with the PHImageManager from the Photos framework instead");
 
 // Returns an ALAssetRepresentation object for the given representation UTI. If the ALAsset does not
 // support the representation, nil is returned.
-- (ALAssetRepresentation *)representationForUTI:(NSString *)representationUTI NS_DEPRECATED_IOS(4_0, 9_0, "Use PHImageRequestOptions with the PHImageManager from the Photos framework instead");
+- (ALAssetRepresentation *)representationForUTI:(NSString *)representationUTI AL_DEPRECATED(4, "Use PHImageRequestOptions with the PHImageManager from the Photos framework instead");
 
 // Returns a CGImage with a square thumbnail of the asset.  The size of the thumbnail is the appropriate size for the platform.  The thumbnail will be in the correct orientation.
-- (CGImageRef)thumbnail NS_DEPRECATED_IOS(4_0, 9_0, "Use requestImageForAsset:targetSize:contentMode:options:resultHandler: on PHImageManager to request a thumbnail sized image for a PHAsset from the Photos framework instead");
+- (CGImageRef)thumbnail AL_DEPRECATED(4, "Use requestImageForAsset:targetSize:contentMode:options:resultHandler: on PHImageManager to request a thumbnail sized image for a PHAsset from the Photos framework instead");
 
 // Returns a CGImage with an aspect ratio thumbnail of the asset.  The size of the thumbnail is the appropriate size for the platform.  The thumbnail will be in the correct orientation.
-- (CGImageRef)aspectRatioThumbnail NS_DEPRECATED_IOS(5_0, 9_0, "Use the PHImageContentMode options to request thumbnail aspect ratio in PHImageRequestOptions with the PHImageManager");
+- (CGImageRef)aspectRatioThumbnail AL_DEPRECATED(5, "Use the PHImageContentMode options to request thumbnail aspect ratio in PHImageRequestOptions with the PHImageManager");
 
 // Saves image data to the saved photos album as a new ALAsset that is considered a modified version of the calling ALAsset.
-- (void)writeModifiedImageDataToSavedPhotosAlbum:(NSData *)imageData metadata:(NSDictionary *)metadata completionBlock:(ALAssetsLibraryWriteImageCompletionBlock)completionBlock NS_DEPRECATED_IOS(5_0, 9_0, "Use creationRequestForAssetFromImage: on PHAssetChangeRequest from the Photos framework to create a new asset instead");
+- (void)writeModifiedImageDataToSavedPhotosAlbum:(NSData *)imageData metadata:(NSDictionary *)metadata completionBlock:(ALAssetsLibraryWriteImageCompletionBlock)completionBlock AL_DEPRECATED(5, "Use creationRequestForAssetFromImage: on PHAssetChangeRequest from the Photos framework to create a new asset instead");
 
 // Saves the video at the specified path to the saved photos album as a new ALAsset that is considered a modified version of the calling ALAsset.
-- (void)writeModifiedVideoAtPathToSavedPhotosAlbum:(NSURL *)videoPathURL completionBlock:(ALAssetsLibraryWriteVideoCompletionBlock)completionBlock NS_DEPRECATED_IOS(5_0, 9_0, "Use creationRequestForAssetFromVideoAtFileURL: on PHAssetChangeRequest from the Photos framework to create a new asset instead");
+- (void)writeModifiedVideoAtPathToSavedPhotosAlbum:(NSURL *)videoPathURL completionBlock:(ALAssetsLibraryWriteVideoCompletionBlock)completionBlock AL_DEPRECATED(5, "Use creationRequestForAssetFromVideoAtFileURL: on PHAssetChangeRequest from the Photos framework to create a new asset instead");
 
 // Returns the original asset if the caller was saved as a modified version of an asset.
 // Returns nil if the caller was not saved as a modified version of an asset.
-@property (nonatomic, readonly) ALAsset *originalAsset NS_DEPRECATED_IOS(5_0, 9_0, "Use the PHImageRequestOptionsVersionOriginal or PHImageRequestOptionsVersionUnadjusted option in PHImageRequestOptions with the PHImageManager from the Photos framework instead");
+@property (nonatomic, readonly) ALAsset *originalAsset AL_DEPRECATED(5, "Use the PHImageRequestOptionsVersionOriginal or PHImageRequestOptionsVersionUnadjusted option in PHImageRequestOptions with the PHImageManager from the Photos framework instead");
 
 // Returns YES if the application is able to edit the asset.  Returns NO if the application is not able to edit the asset.
 // Applications are only allowed to edit assets that they originally wrote.
-@property (nonatomic, readonly, getter=isEditable) BOOL editable NS_DEPRECATED_IOS(5_0, 9_0, "Use canPerformEditOperation: on a PHAsset from the Photos framework instead");
+@property (nonatomic, readonly, getter=isEditable) BOOL editable AL_DEPRECATED(5, "Use canPerformEditOperation: on a PHAsset from the Photos framework instead");
 
 // Replaces the image data in the calling asset with the supplied image data.
 // The caller should check the editable property of the asset to see if it is possible to replace the image data.
 // If the application is able to edit the asset, the completion block will return the same assetURL as the calling asset, since a new asset is not being created.
 // If the application is not able to edit the asset, the completion block will return a nil assetURL and an ALAssetsLibraryWriteFailedError.
-- (void)setImageData:(NSData *)imageData metadata:(NSDictionary *)metadata completionBlock:(ALAssetsLibraryWriteImageCompletionBlock)completionBlock NS_DEPRECATED_IOS(5_0, 9_0, "Use contentEditingOutput on a PHAssetChangeRequest from the Photos framework instead");
+- (void)setImageData:(NSData *)imageData metadata:(NSDictionary *)metadata completionBlock:(ALAssetsLibraryWriteImageCompletionBlock)completionBlock AL_DEPRECATED(5, "Use contentEditingOutput on a PHAssetChangeRequest from the Photos framework instead");
 
 // Replaces the video data in the calling asset with the video at the specified path.
 // The caller should check the editable property of the asset to see if it is possible to replace the video data.
 // If the application is able to edit the asset, the completion block will return the same assetURL as the calling asset, since a new asset is not being created.
 // If the application is not able to edit the asset (see the editable property on ALAsset), the completion block will return a nil assetURL and an ALAssetsLibraryWriteFailedError.
-- (void)setVideoAtPath:(NSURL *)videoPathURL completionBlock:(ALAssetsLibraryWriteVideoCompletionBlock)completionBlock NS_DEPRECATED_IOS(5_0, 9_0, "Use contentEditingOutput on a PHAssetChangeRequest from the Photos framework instead");
+- (void)setVideoAtPath:(NSURL *)videoPathURL completionBlock:(ALAssetsLibraryWriteVideoCompletionBlock)completionBlock AL_DEPRECATED(5, "Use contentEditingOutput on a PHAssetChangeRequest from the Photos framework instead");
 
 @end
-
-#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AssetsLibrary.framework/Headers/ALAssetRepresentation.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AssetsLibrary.framework/Headers/ALAssetRepresentation.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AssetsLibrary.framework/Headers/ALAssetRepresentation.h	2020-05-02 22:38:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AssetsLibrary.framework/Headers/ALAssetRepresentation.h	2020-06-18 10:42:25.000000000 -0400
@@ -16,57 +16,53 @@
 #import <CoreGraphics/CoreGraphics.h>
 #import <AssetsLibrary/AssetsLibrary.h>
 
-#if __IPHONE_4_0 <= __IPHONE_OS_VERSION_MAX_ALLOWED
-
-NS_CLASS_DEPRECATED_IOS(4_0, 9_0, "Use PHImageRequestOptions with the PHImageManager from the Photos framework instead")
+OS_EXPORT AL_DEPRECATED(4, "Use PHImageRequestOptions with the PHImageManager from the Photos framework instead")
 @interface ALAssetRepresentation : NSObject {
 @package
     id _internal;
 }
 
 // Returns the representation's UTI.
-- (NSString *)UTI NS_DEPRECATED_IOS(4_0, 9_0, "Use requestImageDataForAsset:options:resultHandler: on PHImageManager for a PHAsset to request image data from the Photos framework and check the dataUTI passed to your result handler instead");
+- (NSString *)UTI AL_DEPRECATED(4, "Use requestImageDataForAsset:options:resultHandler: on PHImageManager for a PHAsset to request image data from the Photos framework and check the dataUTI passed to your result handler instead");
 
 // Returns the dimensions of this representation.  If the representation does not have valid dimensions, this method will return CGSizeZero.
-- (CGSize)dimensions NS_DEPRECATED_IOS(4_0, 9_0, "Use requestImageForAsset:targetSize:contentMode:options:resultHandler: on PHImageManager to request a targetSize of image for a PHAsset from the Photos framework instead");
+- (CGSize)dimensions AL_DEPRECATED(4, "Use requestImageForAsset:targetSize:contentMode:options:resultHandler: on PHImageManager to request a targetSize of image for a PHAsset from the Photos framework instead");
 
 // Returns the size of the file for this representation. Callers can use this to allocate buffers of the right size for -getBytes:fromOffset:length:error:
-- (long long)size NS_DEPRECATED_IOS(4_0, 9_0, "Use requestImageDataForAsset:options:resultHandler: on PHImageManager to request image data for a PHAsset from the Photos framework instead");
+- (long long)size AL_DEPRECATED(4, "Use requestImageDataForAsset:options:resultHandler: on PHImageManager to request image data for a PHAsset from the Photos framework instead");
 
 // Copies the specified range of bytes into the buffer given by the caller.
 // The method returns the number of bytes actually written to the buffer. The number of bytes read will be 
 // less than the requested range if the range exceeds the file's size.
 // If an error occurs, the method returns 0 and upon return contains an NSError object that describes the problem. Pass NULL if you do not want error information.
-- (NSUInteger)getBytes:(uint8_t *)buffer fromOffset:(long long)offset length:(NSUInteger)length error:(NSError **)error NS_DEPRECATED_IOS(4_0, 9_0, "Use requestImageDataForAsset:options:resultHandler: on PHImageManager to request image data for a PHAsset from the Photos framework instead");
+- (NSUInteger)getBytes:(uint8_t *)buffer fromOffset:(long long)offset length:(NSUInteger)length error:(NSError **)error AL_DEPRECATED(4, "Use requestImageDataForAsset:options:resultHandler: on PHImageManager to request image data for a PHAsset from the Photos framework instead");
 
 // This is a convenience method for -[ALAssetRepresentation CGImageWithOptions:] where options is nil.
-- (CGImageRef)fullResolutionImage NS_DEPRECATED_IOS(4_0, 9_0, "Use requestImageForAsset:targetSize:contentMode:options:resultHandler: on PHImageManager to request a targetSize PHImageManagerMaximumSize for a PHAsset from the Photos framework instead");
+- (CGImageRef)fullResolutionImage AL_DEPRECATED(4, "Use requestImageForAsset:targetSize:contentMode:options:resultHandler: on PHImageManager to request a targetSize PHImageManagerMaximumSize for a PHAsset from the Photos framework instead");
 
 // This is a convenience method that returns a full resolution CGImage of the representation. It takes a dictionary
 // of options as described for CGImageSourceCreateWithData() or CGImageSourceCreateWithURL()
-- (CGImageRef)CGImageWithOptions:(NSDictionary *)options NS_DEPRECATED_IOS(4_0, 9_0, "Use requestImageForAsset:targetSize:contentMode:options:resultHandler: on PHImageManager to request a targetSize of image for a PHAsset from the Photos framework instead");
+- (CGImageRef)CGImageWithOptions:(NSDictionary *)options AL_DEPRECATED(4, "Use requestImageForAsset:targetSize:contentMode:options:resultHandler: on PHImageManager to request a targetSize of image for a PHAsset from the Photos framework instead");
 
 // Returns a CGImage of the representation that is appropriate for displaying full screen.
 // The dimensions of this image will be dependent on the hardware that the application is running on and does not mean it will match the dimensions of the screen.
-- (CGImageRef)fullScreenImage NS_DEPRECATED_IOS(4_0, 9_0, "Use requestImageForAsset:targetSize:contentMode:options:resultHandler: on PHImageManager to request a targetSize of image for a PHAsset from the Photos framework instead");
+- (CGImageRef)fullScreenImage AL_DEPRECATED(4, "Use requestImageForAsset:targetSize:contentMode:options:resultHandler: on PHImageManager to request a targetSize of image for a PHAsset from the Photos framework instead");
 
 // Returns a persistent URL uniquely identifying the representation
-- (NSURL *)url NS_DEPRECATED_IOS(4_0, 9_0, "Use PHImageRequestOptions with the PHImageManager instead");
+- (NSURL *)url AL_DEPRECATED(4, "Use PHImageRequestOptions with the PHImageManager instead");
 
 // Returns a dictionary of dictionaries of metadata for the representation.
 // If the representation is one that the system cannot interpret, nil is returned.
-- (NSDictionary *)metadata NS_DEPRECATED_IOS(4_0, 9_0, "Use CGImageSourceCopyPropertiesAtIndex() to retrieve metadata from an image returned by the PHImageManager from the Photos framework instead");
+- (NSDictionary *)metadata AL_DEPRECATED(4, "Use CGImageSourceCopyPropertiesAtIndex() to retrieve metadata from an image returned by the PHImageManager from the Photos framework instead");
 
 // Returns the representation's orientation as defined in ALAssetOrientation.
-- (ALAssetOrientation)orientation NS_DEPRECATED_IOS(4_0, 9_0, "Use the orientation of the UIImage returned for a PHAsset from the PHImageManager from the Photos framework instead");
+- (ALAssetOrientation)orientation AL_DEPRECATED(4, "Use the orientation of the UIImage returned for a PHAsset from the PHImageManager from the Photos framework instead");
 
 // Returns the representation's scale.
-- (float)scale NS_DEPRECATED_IOS(4_0, 9_0, "Use requestImageForAsset:targetSize:contentMode:options:resultHandler: on PHImageManager to request a targetSize of image for a PHAsset from the Photos framework instead");
+- (float)scale AL_DEPRECATED(4, "Use requestImageForAsset:targetSize:contentMode:options:resultHandler: on PHImageManager to request a targetSize of image for a PHAsset from the Photos framework instead");
 
 // Returns a string representing the filename of the representation on disk.  
-// For representations synced from iTunes, this will be the filename of the represenation on the host.
-- (NSString *)filename NS_DEPRECATED_IOS(5_0, 9_0, "Use the Photos framework instead");
+// For representations synced from iTunes, this will be the filename of the representation on the host.
+- (NSString *)filename AL_DEPRECATED(5, "Use the Photos framework instead");
 
 @end
-
-#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AssetsLibrary.framework/Headers/ALAssetsFilter.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AssetsLibrary.framework/Headers/ALAssetsFilter.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AssetsLibrary.framework/Headers/ALAssetsFilter.h	2020-05-02 22:41:12.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AssetsLibrary.framework/Headers/ALAssetsFilter.h	2020-06-18 10:43:39.000000000 -0400
@@ -11,10 +11,9 @@
  */
 
 #import <Foundation/Foundation.h>
+#import <AssetsLibrary/ALAssetsLibrary.h>
 
-#if __IPHONE_4_0 <= __IPHONE_OS_VERSION_MAX_ALLOWED
-
-NS_CLASS_DEPRECATED_IOS(4_0, 9_0, "Use fetchAssetsInAssetCollection:options: on PHAsset and set a mediaType predicate on the PHFetchOptions from the Photos framework instead")
+OS_EXPORT AL_DEPRECATED(4, "Use fetchAssetsInAssetCollection:options: on PHAsset and set a mediaType predicate on the PHFetchOptions from the Photos framework instead")
 @interface ALAssetsFilter : NSObject {
 @package
     id _internal;
@@ -28,5 +27,3 @@
 + (ALAssetsFilter *)allAssets;
 
 @end
-
-#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AssetsLibrary.framework/Headers/ALAssetsGroup.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AssetsLibrary.framework/Headers/ALAssetsGroup.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AssetsLibrary.framework/Headers/ALAssetsGroup.h	2020-05-02 22:38:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AssetsLibrary.framework/Headers/ALAssetsGroup.h	2020-06-12 00:59:10.000000000 -0400
@@ -13,10 +13,9 @@
 
 #import <Foundation/Foundation.h>
 
+#import <AssetsLibrary/ALAssetsLibrary.h>
 #import <CoreGraphics/CoreGraphics.h>
 
-#if __IPHONE_4_0 <= __IPHONE_OS_VERSION_MAX_ALLOWED
-
 @class ALAsset;
 @class ALAssetsGroup;
 @class ALAssetsFilter;
@@ -26,55 +25,53 @@
 // The index argument indicates which asset is being returned. In the case where no asset is found, index will be set to NSNotFound and stop to YES.
 // When the enumeration is done, the block will be called with result set to nil and index set to NSNotFound.
 // Setting the output argument stop to YES will finish the enumeration.
-typedef void (^ALAssetsGroupEnumerationResultsBlock)(ALAsset *result, NSUInteger index, BOOL *stop) NS_DEPRECATED_IOS(4_0, 9_0, "Use the PHFetchResult returned by fetchAssetsInAssetCollection:options: on PHAsset from the Photos framework to enumerate the assets in an asset collection instead");
+typedef void (^ALAssetsGroupEnumerationResultsBlock)(ALAsset *result, NSUInteger index, BOOL *stop) AL_DEPRECATED(4, "Use the PHFetchResult returned by fetchAssetsInAssetCollection:options: on PHAsset from the Photos framework to enumerate the assets in an asset collection instead");
 
 // Groups Properties
-extern NSString *const ALAssetsGroupPropertyName NS_DEPRECATED_IOS(4_0, 9_0, "Use the localizedTitle property on a PHAssetCollection from the Photos framework instead");              // An NSString with the name of the group
-extern NSString *const ALAssetsGroupPropertyType NS_DEPRECATED_IOS(4_0, 9_0, "Use the assetCollectionType and assetCollectionSubtype properties on a PHAssetCollection from the Photos framework instead");              // An ALAssetsGroupType wrapped in an NSNumber
-extern NSString *const ALAssetsGroupPropertyPersistentID NS_DEPRECATED_IOS(4_0, 9_0, "Use the localIdentifier property on a PHAssetCollection from the Photos framework instead");      // An NSString with the group's persistent ID. 
-extern NSString *const ALAssetsGroupPropertyURL NS_DEPRECATED_IOS(5_0, 9_0, "Use the localIdentifier property on a PHAssetCollection from the Photos framework, or to lookup PHAssetCollections by a previously known ALAssetsGroupPropertyURL use fetchAssetCollectionsWithALAssetGroupURLs:options: instead");              // An NSURL that uniquely identifies the group
+extern NSString *const ALAssetsGroupPropertyName AL_DEPRECATED(4, "Use the localizedTitle property on a PHAssetCollection from the Photos framework instead");              // An NSString with the name of the group
+extern NSString *const ALAssetsGroupPropertyType AL_DEPRECATED(4, "Use the assetCollectionType and assetCollectionSubtype properties on a PHAssetCollection from the Photos framework instead");              // An ALAssetsGroupType wrapped in an NSNumber
+extern NSString *const ALAssetsGroupPropertyPersistentID AL_DEPRECATED(4, "Use the localIdentifier property on a PHAssetCollection from the Photos framework instead");      // An NSString with the group's persistent ID. 
+extern NSString *const ALAssetsGroupPropertyURL AL_DEPRECATED(5, "Use the localIdentifier property on a PHAssetCollection from the Photos framework, or to lookup PHAssetCollections by a previously known ALAssetsGroupPropertyURL use fetchAssetCollectionsWithALAssetGroupURLs:options: instead");              // An NSURL that uniquely identifies the group
 
 
 
-NS_CLASS_DEPRECATED_IOS(4_0, 9_0, "Use PHAssetCollection from the Photos framework instead")
+OS_EXPORT AL_DEPRECATED(4, "Use PHAssetCollection from the Photos framework instead")
 @interface ALAssetsGroup : NSObject {
 @package
     id _internal;
 }
 
 // Use this method to get information about the group.
-- (id)valueForProperty:(NSString *)property NS_DEPRECATED_IOS(4_0, 9_0, "Use the class properties on a PHAssetCollection in the Photos framework instead");
+- (id)valueForProperty:(NSString *)property AL_DEPRECATED(4, "Use the class properties on a PHAssetCollection in the Photos framework instead");
 
 // Returns a CGImage of the poster photo for the group.  The thumbnail will be in the correct orientation.
-- (CGImageRef)posterImage NS_DEPRECATED_IOS(4_0, 9_0, "Use fetchKeyAssetsInAssetCollection:options: on PHAsset, then use the PHImageManager to request image data for key assets in the asset collection from the Photos framework instead");
+- (CGImageRef)posterImage AL_DEPRECATED(4, "Use fetchKeyAssetsInAssetCollection:options: on PHAsset, then use the PHImageManager to request image data for key assets in the asset collection from the Photos framework instead");
 
 // Set the ALAssetsFilter on the group to filter the group contents. This does not execute the filter. 
 // For that, -enumerateAssetsUsingBlock:doneBlock: or -numberOfAssets needs to be called. 
 // If no filter is set, the enumeration will return all the assets in the group.
 // Only one filter is active at a time. Calling this method again resets the filter and does not affect any enumeration that may be in flight.
-- (void)setAssetsFilter:(ALAssetsFilter *)filter NS_DEPRECATED_IOS(4_0, 9_0, "Use fetchAssetsInAssetCollection:options: on PHAsset with a predicate in the PHFetchOptions from the Photos framework to filter the assets in an asset collection instead");
+- (void)setAssetsFilter:(ALAssetsFilter *)filter AL_DEPRECATED(4, "Use fetchAssetsInAssetCollection:options: on PHAsset with a predicate in the PHFetchOptions from the Photos framework to filter the assets in an asset collection instead");
 
 // Get the number of assets in the group that match the filter.
 // If no filter is set, it returns the count of all assets in the group.
-- (NSInteger)numberOfAssets NS_DEPRECATED_IOS(4_0, 9_0, "Use the estimatedAssetCount on PHAssetCollection for a quick estimate of the total assets in a collection (or fetch the assets to get an exact value) from the Photos framework instead");
+- (NSInteger)numberOfAssets AL_DEPRECATED(4, "Use the estimatedAssetCount on PHAssetCollection for a quick estimate of the total assets in a collection (or fetch the assets to get an exact value) from the Photos framework instead");
 
 // These methods are used to retrieve the assets that match the filter.  
 // The caller can specify which results are returned using an NSIndexSet. The index set's count or lastIndex cannot exceed -numberOfAssets.
 // 'enumerationBlock' is used to pass back results to the caller and provide the opportunity to stop the filter.
 // When the enumeration is done, 'enumerationBlock' will be called with result set to nil and index set to NSNotFound.
 // If the application has not been granted access to the data, 'enumerationBlock' will be called with result set to nil, index set to NSNotFound, and stop set to YES.
-- (void)enumerateAssetsUsingBlock:(ALAssetsGroupEnumerationResultsBlock)enumerationBlock NS_DEPRECATED_IOS(4_0, 9_0, "Use the PHFetchResult returned by fetchAssetsInAssetCollection:options: on PHAsset to enumerate the assets in an asset collection from the Photos framework instead");
-- (void)enumerateAssetsWithOptions:(NSEnumerationOptions)options usingBlock:(ALAssetsGroupEnumerationResultsBlock)enumerationBlock NS_DEPRECATED_IOS(4_0, 9_0, "Use the PHFetchResult returned by fetchAssetsInAssetCollection:options: on PHAsset to enumerate the assets in an asset collection from the Photos framework instead");
-- (void)enumerateAssetsAtIndexes:(NSIndexSet *)indexSet options:(NSEnumerationOptions)options usingBlock:(ALAssetsGroupEnumerationResultsBlock)enumerationBlock NS_DEPRECATED_IOS(4_0, 9_0, "Use the PHFetchResult returned by fetchAssetsInAssetCollection:options: on PHAsset to enumerate the assets in an asset collection from the Photos framework instead");
+- (void)enumerateAssetsUsingBlock:(ALAssetsGroupEnumerationResultsBlock)enumerationBlock AL_DEPRECATED(4, "Use the PHFetchResult returned by fetchAssetsInAssetCollection:options: on PHAsset to enumerate the assets in an asset collection from the Photos framework instead");
+- (void)enumerateAssetsWithOptions:(NSEnumerationOptions)options usingBlock:(ALAssetsGroupEnumerationResultsBlock)enumerationBlock AL_DEPRECATED(4, "Use the PHFetchResult returned by fetchAssetsInAssetCollection:options: on PHAsset to enumerate the assets in an asset collection from the Photos framework instead");
+- (void)enumerateAssetsAtIndexes:(NSIndexSet *)indexSet options:(NSEnumerationOptions)options usingBlock:(ALAssetsGroupEnumerationResultsBlock)enumerationBlock AL_DEPRECATED(4, "Use the PHFetchResult returned by fetchAssetsInAssetCollection:options: on PHAsset to enumerate the assets in an asset collection from the Photos framework instead");
 
 // Returns YES if the application is able to edit the group.  Returns NO if the application is not able to edit the group.
-@property (nonatomic, readonly, getter=isEditable) BOOL editable NS_DEPRECATED_IOS(5_0, 9_0, "Use canPerformEditOperation: on a PHAssetCollection from the Photos framework instead");
+@property (nonatomic, readonly, getter=isEditable) BOOL editable AL_DEPRECATED(5, "Use canPerformEditOperation: on a PHAssetCollection from the Photos framework instead");
 
 // Add an existing ALAsset to the group.  An asset can belong to multiple ALAssetsGroups.
 // The caller should check the editable property of the group to see if it is possible to add an asset to the group.
 // Returns YES if the asset was added successfully.  Returns NO if the group is not editable, or if the asset was not able to be added to the group.
-- (BOOL)addAsset:(ALAsset *)asset NS_DEPRECATED_IOS(5_0, 9_0, "Use addAssets: on a PHAssetCollectionChangeRequest: created from a PHAssetCollection in the Photos framework instead");
+- (BOOL)addAsset:(ALAsset *)asset AL_DEPRECATED(5, "Use addAssets: on a PHAssetCollectionChangeRequest: created from a PHAssetCollection in the Photos framework instead");
 
 @end
-
-#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AssetsLibrary.framework/Headers/ALAssetsLibrary.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AssetsLibrary.framework/Headers/ALAssetsLibrary.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AssetsLibrary.framework/Headers/ALAssetsLibrary.h	2020-05-02 22:38:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AssetsLibrary.framework/Headers/ALAssetsLibrary.h	2020-06-18 10:43:39.000000000 -0400
@@ -15,68 +15,66 @@
 #import <Foundation/Foundation.h>
 #import <CoreGraphics/CoreGraphics.h>
 
-#if __IPHONE_4_0 <= __IPHONE_OS_VERSION_MAX_ALLOWED
+#define AL_DEPRECATED(x,msg) API_DEPRECATED(msg, ios(x,9)) API_UNAVAILABLE(macos)
 
 @class ALAsset;
 @class ALAssetsGroup;
 
 typedef NS_ENUM(NSInteger, ALAssetOrientation) {
-    ALAssetOrientationUp NS_ENUM_DEPRECATED_IOS(4_0, 9_0),            // default orientation
-    ALAssetOrientationDown NS_ENUM_DEPRECATED_IOS(4_0, 9_0),          // 180 deg rotation
-    ALAssetOrientationLeft NS_ENUM_DEPRECATED_IOS(4_0, 9_0),          // 90 deg CCW
-    ALAssetOrientationRight NS_ENUM_DEPRECATED_IOS(4_0, 9_0),         // 90 deg CW
-    ALAssetOrientationUpMirrored NS_ENUM_DEPRECATED_IOS(4_0, 9_0),    // as above but image mirrored along other axis. horizontal flip
-    ALAssetOrientationDownMirrored NS_ENUM_DEPRECATED_IOS(4_0, 9_0),  // horizontal flip
-    ALAssetOrientationLeftMirrored NS_ENUM_DEPRECATED_IOS(4_0, 9_0),  // vertical flip
-    ALAssetOrientationRightMirrored NS_ENUM_DEPRECATED_IOS(4_0, 9_0), // vertical flip
-} NS_DEPRECATED_IOS(4_0, 9_0, "Use UIImageOrientation in the Photos framework instead");
+    ALAssetOrientationUp AL_DEPRECATED(4, "Use UIImageOrientation in the Photos framework instead"),            // default orientation
+    ALAssetOrientationDown AL_DEPRECATED(4, "Use UIImageOrientation in the Photos framework instead"),          // 180 deg rotation
+    ALAssetOrientationLeft AL_DEPRECATED(4, "Use UIImageOrientation in the Photos framework instead"),          // 90 deg CCW
+    ALAssetOrientationRight AL_DEPRECATED(4, "Use UIImageOrientation in the Photos framework instead"),         // 90 deg CW
+    ALAssetOrientationUpMirrored AL_DEPRECATED(4, "Use UIImageOrientation in the Photos framework instead"),    // as above but image mirrored along other axis. horizontal flip
+    ALAssetOrientationDownMirrored AL_DEPRECATED(4, "Use UIImageOrientation in the Photos framework instead"),  // horizontal flip
+    ALAssetOrientationLeftMirrored AL_DEPRECATED(4, "Use UIImageOrientation in the Photos framework instead"),  // vertical flip
+    ALAssetOrientationRightMirrored AL_DEPRECATED(4, "Use UIImageOrientation in the Photos framework instead"), // vertical flip
+} AL_DEPRECATED(4, "Use UIImageOrientation in the Photos framework instead");
 
 enum {
-    ALAssetsGroupLibrary     NS_ENUM_DEPRECATED_IOS(4_0, 9_0) = (1 << 0),         // The Library group that includes all assets.
-    ALAssetsGroupAlbum       NS_ENUM_DEPRECATED_IOS(4_0, 9_0) = (1 << 1),         // All the albums synced from iTunes or created on the device.
-    ALAssetsGroupEvent       NS_ENUM_DEPRECATED_IOS(4_0, 9_0) = (1 << 2),         // All the events synced from iTunes.
-    ALAssetsGroupFaces       NS_ENUM_DEPRECATED_IOS(4_0, 9_0) = (1 << 3),         // All the faces albums synced from iTunes.
-    ALAssetsGroupSavedPhotos NS_ENUM_DEPRECATED_IOS(4_0, 9_0) = (1 << 4),         // The Saved Photos album.
-#if __IPHONE_5_0 <= __IPHONE_OS_VERSION_MAX_ALLOWED
-    ALAssetsGroupPhotoStream NS_ENUM_DEPRECATED_IOS(5_0, 9_0) = (1 << 5),         // The PhotoStream album.
-#endif
-    ALAssetsGroupAll         NS_ENUM_DEPRECATED_IOS(4_0, 9_0) = 0xFFFFFFFF,       // The same as ORing together all the available group types,
+    ALAssetsGroupLibrary     AL_DEPRECATED(4, "Use PHAssetCollectionType and PHAssetCollectionSubtype in the Photos framework instead") = (1 << 0),         // The Library group that includes all assets.
+    ALAssetsGroupAlbum       AL_DEPRECATED(4, "Use PHAssetCollectionType and PHAssetCollectionSubtype in the Photos framework instead") = (1 << 1),         // All the albums synced from iTunes or created on the device.
+    ALAssetsGroupEvent       AL_DEPRECATED(4, "Use PHAssetCollectionType and PHAssetCollectionSubtype in the Photos framework instead") = (1 << 2),         // All the events synced from iTunes.
+    ALAssetsGroupFaces       AL_DEPRECATED(4, "Use PHAssetCollectionType and PHAssetCollectionSubtype in the Photos framework instead") = (1 << 3),         // All the faces albums synced from iTunes.
+    ALAssetsGroupSavedPhotos AL_DEPRECATED(4, "Use PHAssetCollectionType and PHAssetCollectionSubtype in the Photos framework instead") = (1 << 4),         // The Saved Photos album.
+    ALAssetsGroupPhotoStream AL_DEPRECATED(5, "Use PHAssetCollectionType and PHAssetCollectionSubtype in the Photos framework instead") = (1 << 5),         // The PhotoStream album.
+    ALAssetsGroupAll         AL_DEPRECATED(4, "Use PHAssetCollectionType and PHAssetCollectionSubtype in the Photos framework instead") = 0xFFFFFFFF,       // The same as ORing together all the available group types,
 };
-typedef NSUInteger ALAssetsGroupType NS_DEPRECATED_IOS(4_0, 9_0, "Use PHAssetCollectionType and PHAssetCollectionSubtype in the Photos framework instead");
+typedef NSUInteger ALAssetsGroupType AL_DEPRECATED(4, "Use PHAssetCollectionType and PHAssetCollectionSubtype in the Photos framework instead");
 
 typedef NS_ENUM(NSInteger, ALAuthorizationStatus) {
-    ALAuthorizationStatusNotDetermined NS_ENUM_DEPRECATED_IOS(6_0, 9_0) = 0, // User has not yet made a choice with regards to this application
-    ALAuthorizationStatusRestricted NS_ENUM_DEPRECATED_IOS(6_0, 9_0),        // This application is not authorized to access photo data.
-                                            // The user cannot change this application’s status, possibly due to active restrictions
-                                            //  such as parental controls being in place.
-    ALAuthorizationStatusDenied NS_ENUM_DEPRECATED_IOS(6_0, 9_0),            // User has explicitly denied this application access to photos data.
-    ALAuthorizationStatusAuthorized NS_ENUM_DEPRECATED_IOS(6_0, 9_0)        // User has authorized this application to access photos data.
-} NS_DEPRECATED_IOS(6_0, 9_0, "Use PHAuthorizationStatus in the Photos framework instead");
+    ALAuthorizationStatusNotDetermined AL_DEPRECATED(6, "Use PHAuthorizationStatus in the Photos framework instead") = 0, // User has not yet made a choice with regards to this application
+    ALAuthorizationStatusRestricted AL_DEPRECATED(6, "Use PHAuthorizationStatus in the Photos framework instead"),        // This application is not authorized to access photo data.
+                                                                                                                          // The user cannot change this application’s status, possibly due to active restrictions
+                                                                                                                          //  such as parental controls being in place.
+    ALAuthorizationStatusDenied AL_DEPRECATED(6, "Use PHAuthorizationStatus in the Photos framework instead"),            // User has explicitly denied this application access to photos data.
+    ALAuthorizationStatusAuthorized AL_DEPRECATED(6, "Use PHAuthorizationStatus in the Photos framework instead")         // User has authorized this application to access photos data.
+} AL_DEPRECATED(6, "Use PHAuthorizationStatus in the Photos framework instead");
 
 
 // This block is executed when a match is found during enumeration. The match is passed to the block in the group argument.
 // When the enumeration is done, the block will be called with group set to nil.
 // Setting the output argument stop to YES will finish the enumeration.
-typedef void (^ALAssetsLibraryGroupsEnumerationResultsBlock)(ALAssetsGroup *group, BOOL *stop) NS_DEPRECATED_IOS(4_0, 9_0, "Use the PHFetchResult returned by fetchAssetCollectionsInCollectionList:options: on PHAssetCollection from the Photos framework to enumerate the asset collections in a collection list instead");
+typedef void (^ALAssetsLibraryGroupsEnumerationResultsBlock)(ALAssetsGroup *group, BOOL *stop) AL_DEPRECATED(4, "Use the PHFetchResult returned by fetchAssetCollectionsInCollectionList:options: on PHAssetCollection from the Photos framework to enumerate the asset collections in a collection list instead");
 
 // This block is executed if the user has granted access to the caller to access the data managed by the framework.
 // If the asset is not found, asset is nil.
-typedef void (^ALAssetsLibraryAssetForURLResultBlock)(ALAsset *asset) NS_DEPRECATED_IOS(4_0, 9_0, "Use fetchAssetsWithLocalIdentifiers:options: on PHAsset to fetch assets by local identifier (or to lookup PHAssets by a previously known ALAssetPropertyAssetURL use fetchAssetsWithALAssetURLs:options:) from the Photos framework instead");
+typedef void (^ALAssetsLibraryAssetForURLResultBlock)(ALAsset *asset) AL_DEPRECATED(4, "Use fetchAssetsWithLocalIdentifiers:options: on PHAsset to fetch assets by local identifier (or to lookup PHAssets by a previously known ALAssetPropertyAssetURL use fetchAssetsWithALAssetURLs:options:) from the Photos framework instead");
 
 // This block is executed if the user has granted access to the caller to access the data managed by the framework.
 // If the group is not found, group is nil.
-typedef void (^ALAssetsLibraryGroupResultBlock)(ALAssetsGroup *group) NS_DEPRECATED_IOS(5_0, 9_0, "Use fetchAssetCollectionsWithLocalIdentifiers:options: on PHAssetCollection to fetch the asset collections by local identifier (or to lookup PHAssetCollections by a previously known ALAssetsGroupPropertyURL use fetchAssetCollectionsWithALAssetGroupURLs:options:) from the Photos framework instead");
+typedef void (^ALAssetsLibraryGroupResultBlock)(ALAssetsGroup *group) AL_DEPRECATED(5, "Use fetchAssetCollectionsWithLocalIdentifiers:options: on PHAssetCollection to fetch the asset collections by local identifier (or to lookup PHAssetCollections by a previously known ALAssetsGroupPropertyURL use fetchAssetCollectionsWithALAssetGroupURLs:options:) from the Photos framework instead");
 
 // This block is executed if the user does not grant access to the caller to access the data managed by the framework or if the data is currently unavailable.
-typedef void (^ALAssetsLibraryAccessFailureBlock)(NSError *error) NS_DEPRECATED_IOS(4_0, 9_0, "Use the Photos framework instead");
+typedef void (^ALAssetsLibraryAccessFailureBlock)(NSError *error) AL_DEPRECATED(4, "Use the Photos framework instead");
 
 // This block is executed when saving an image by -writeImageToSavedPhotosAlbum:completionBlock: finishes. The assetURL can later be used to reference the saved image.
-typedef void (^ALAssetsLibraryWriteImageCompletionBlock)(NSURL *assetURL, NSError *error) NS_DEPRECATED_IOS(4_0, 9_0, "Use performChanges:completionHandler: or performChangesAndWait: on the shared PHPhotoLibrary with a PHAssetChangeRequest from the Photos framework instead");
+typedef void (^ALAssetsLibraryWriteImageCompletionBlock)(NSURL *assetURL, NSError *error) AL_DEPRECATED(4, "Use performChanges:completionHandler: or performChangesAndWait: on the shared PHPhotoLibrary with a PHAssetChangeRequest from the Photos framework instead");
 // This block is executed when saving a video by -writeVideoAtPathToSavedPhotosAlbum:completionBlock: finishes. The assetURL can later be used to reference the saved video.
-typedef void (^ALAssetsLibraryWriteVideoCompletionBlock)(NSURL *assetURL, NSError *error) NS_DEPRECATED_IOS(4_0, 9_0, "Use performChanges:completionHandler: or performChangesAndWait: on the shared PHPhotoLibrary with a PHAssetChangeRequest from the Photos framework instead");
+typedef void (^ALAssetsLibraryWriteVideoCompletionBlock)(NSURL *assetURL, NSError *error) AL_DEPRECATED(4, "Use performChanges:completionHandler: or performChangesAndWait: on the shared PHPhotoLibrary with a PHAssetChangeRequest from the Photos framework instead");
 
 
-NS_CLASS_DEPRECATED_IOS(4_0, 9_0, "Use PHPhotoLibrary from the Photos framework instead")
+OS_EXPORT AL_DEPRECATED(4, "Use PHPhotoLibrary from the Photos framework instead")
 @interface ALAssetsLibrary : NSObject {
 @package
     id _internal;
@@ -87,44 +85,44 @@
 // When the enumeration is done, 'enumerationBlock' will be called with group set to nil.
 // When groups are enumerated, the user may be asked to confirm the application's access to the data. If the user denies access to the application or if no application is allowed to access the data, the failure block will be called.
 // If the data is currently unavailable, the failure block will be called.
-- (void)enumerateGroupsWithTypes:(ALAssetsGroupType)types usingBlock:(ALAssetsLibraryGroupsEnumerationResultsBlock)enumerationBlock failureBlock:(ALAssetsLibraryAccessFailureBlock)failureBlock NS_DEPRECATED_IOS(4_0, 9_0, "Use the PHFetchResult returned by one of the fetch... methods on PHAssetCollection from the Photos framework to enumerate asset collections instead");
+- (void)enumerateGroupsWithTypes:(ALAssetsGroupType)types usingBlock:(ALAssetsLibraryGroupsEnumerationResultsBlock)enumerationBlock failureBlock:(ALAssetsLibraryAccessFailureBlock)failureBlock AL_DEPRECATED(4, "Use the PHFetchResult returned by one of the fetch... methods on PHAssetCollection from the Photos framework to enumerate asset collections instead");
 
 // Returns an ALAsset object in the result block for a URL previously retrieved from an ALAsset object.
 // When the ALAsset is requested, the user may be asked to confirm the application's access to the data. If the user denies access to the application or if no application is allowed to access the data, the failure block will be called.
 // If the data is currently unavailable, the failure block will be called.
-- (void)assetForURL:(NSURL *)assetURL resultBlock:(ALAssetsLibraryAssetForURLResultBlock)resultBlock failureBlock:(ALAssetsLibraryAccessFailureBlock)failureBlock NS_DEPRECATED_IOS(4_0, 9_0, "Use fetchAssetsWithLocalIdentifiers:options: on PHAsset to fetch assets by local identifier (or to lookup PHAssets by a previously known ALAssetPropertyAssetURL use fetchAssetsWithALAssetURLs:options:) from the Photos framework instead");
+- (void)assetForURL:(NSURL *)assetURL resultBlock:(ALAssetsLibraryAssetForURLResultBlock)resultBlock failureBlock:(ALAssetsLibraryAccessFailureBlock)failureBlock AL_DEPRECATED(4, "Use fetchAssetsWithLocalIdentifiers:options: on PHAsset to fetch assets by local identifier (or to lookup PHAssets by a previously known ALAssetPropertyAssetURL use fetchAssetsWithALAssetURLs:options:) from the Photos framework instead");
 
 // Returns an ALAssetsGroup object in the result block for a URL previously retrieved from an ALAssetsGroup object.
 // When the ALAssetsGroup is requested, the user may be asked to confirm the application's access to the data.  If the user denies access to the application or if no application is allowed to access the data, the failure block will be called.
 // If the data is currently unavailable, the failure block will be called.
-- (void)groupForURL:(NSURL *)groupURL resultBlock:(ALAssetsLibraryGroupResultBlock)resultBlock failureBlock:(ALAssetsLibraryAccessFailureBlock)failureBlock NS_DEPRECATED_IOS(5_0, 9_0, "Use fetchAssetCollectionsWithLocalIdentifiers:options: on PHAssetCollection to fetch the asset collections by local identifier (or to lookup PHAssetCollections by a previously known ALAssetsGroupPropertyURL use fetchAssetCollectionsWithALAssetGroupURLs:options:) from the Photos framework instead");
+- (void)groupForURL:(NSURL *)groupURL resultBlock:(ALAssetsLibraryGroupResultBlock)resultBlock failureBlock:(ALAssetsLibraryAccessFailureBlock)failureBlock AL_DEPRECATED(5, "Use fetchAssetCollectionsWithLocalIdentifiers:options: on PHAssetCollection to fetch the asset collections by local identifier (or to lookup PHAssetCollections by a previously known ALAssetsGroupPropertyURL use fetchAssetCollectionsWithALAssetGroupURLs:options:) from the Photos framework instead");
 
 // Add a new ALAssetsGroup to the library.
 // The name of the ALAssetsGroup is name and the type is ALAssetsGroupAlbum.  The editable property of this ALAssetsGroup returns YES.
 // If name conflicts with another ALAssetsGroup with the same name, then the group is not created and the result block returns a nil group.
 // When the ALAssetsGroup is added, the user may be asked to confirm the application's access to the data.  If the user denies access to the application or if no application is allowed to access the data, the failure block will be called.
 // If the data is currently unavailable, the failure block will be called.
-- (void)addAssetsGroupAlbumWithName:(NSString *)name resultBlock:(ALAssetsLibraryGroupResultBlock)resultBlock failureBlock:(ALAssetsLibraryAccessFailureBlock)failureBlock NS_DEPRECATED_IOS(5_0, 9_0, "Use creationRequestForAssetCollectionWithTitle: on PHAssetCollectionChangeRequest from the Photos framework to create a new asset collection instead");
+- (void)addAssetsGroupAlbumWithName:(NSString *)name resultBlock:(ALAssetsLibraryGroupResultBlock)resultBlock failureBlock:(ALAssetsLibraryAccessFailureBlock)failureBlock AL_DEPRECATED(5, "Use creationRequestForAssetCollectionWithTitle: on PHAssetCollectionChangeRequest from the Photos framework to create a new asset collection instead");
 
 // These methods can be used to add photos or videos to the saved photos album.
 
 // With a UIImage, the API user can use -[UIImage CGImage] to get a CGImageRef, and cast -[UIImage imageOrientation] to ALAssetOrientation.
-- (void)writeImageToSavedPhotosAlbum:(CGImageRef)imageRef orientation:(ALAssetOrientation)orientation completionBlock:(ALAssetsLibraryWriteImageCompletionBlock)completionBlock NS_DEPRECATED_IOS(4_0, 9_0, "Use creationRequestForAssetFromImage: on PHAssetChangeRequest from the Photos framework to create a new asset instead");
+- (void)writeImageToSavedPhotosAlbum:(CGImageRef)imageRef orientation:(ALAssetOrientation)orientation completionBlock:(ALAssetsLibraryWriteImageCompletionBlock)completionBlock AL_DEPRECATED(4, "Use creationRequestForAssetFromImage: on PHAssetChangeRequest from the Photos framework to create a new asset instead");
 
 // The API user will have to specify the orientation key in the metadata dictionary to preserve the orientation of the image
-- (void)writeImageToSavedPhotosAlbum:(CGImageRef)imageRef metadata:(NSDictionary *)metadata completionBlock:(ALAssetsLibraryWriteImageCompletionBlock)completionBlock NS_DEPRECATED_IOS(4_1, 9_0, "Use creationRequestForAssetFromImage: on PHAssetChangeRequest from the Photos framework to create a new asset instead");
+- (void)writeImageToSavedPhotosAlbum:(CGImageRef)imageRef metadata:(NSDictionary *)metadata completionBlock:(ALAssetsLibraryWriteImageCompletionBlock)completionBlock AL_DEPRECATED(4.1, "Use creationRequestForAssetFromImage: on PHAssetChangeRequest from the Photos framework to create a new asset instead");
 
 // If there is a conflict between the metadata in the image data and the metadata dictionary, the image data metadata values will be overwritten
-- (void)writeImageDataToSavedPhotosAlbum:(NSData *)imageData metadata:(NSDictionary *)metadata completionBlock:(ALAssetsLibraryWriteImageCompletionBlock)completionBlock NS_DEPRECATED_IOS(4_1, 9_0, "Use creationRequestForAssetFromImageData: on PHAssetChangeRequest from the Photos framework to create a new asset instead");
+- (void)writeImageDataToSavedPhotosAlbum:(NSData *)imageData metadata:(NSDictionary *)metadata completionBlock:(ALAssetsLibraryWriteImageCompletionBlock)completionBlock AL_DEPRECATED(4.1, "Use creationRequestForAssetFromImageData: on PHAssetChangeRequest from the Photos framework to create a new asset instead");
 
-- (void)writeVideoAtPathToSavedPhotosAlbum:(NSURL *)videoPathURL completionBlock:(ALAssetsLibraryWriteVideoCompletionBlock)completionBlock NS_DEPRECATED_IOS(4_0, 9_0, "Use creationRequestForAssetFromVideoAtFilePath: on PHAssetChangeRequest from the Photos framework to create a new asset instead");
-- (BOOL)videoAtPathIsCompatibleWithSavedPhotosAlbum:(NSURL *)videoPathURL NS_DEPRECATED_IOS(5_0, 9_0, "Use isCompatibleWithSavedPhotosAlbum on AVAsset instead");
+- (void)writeVideoAtPathToSavedPhotosAlbum:(NSURL *)videoPathURL completionBlock:(ALAssetsLibraryWriteVideoCompletionBlock)completionBlock AL_DEPRECATED(4, "Use creationRequestForAssetFromVideoAtFilePath: on PHAssetChangeRequest from the Photos framework to create a new asset instead");
+- (BOOL)videoAtPathIsCompatibleWithSavedPhotosAlbum:(NSURL *)videoPathURL AL_DEPRECATED(5, "Use isCompatibleWithSavedPhotosAlbum on AVAsset instead");
 
 // Returns photo data authorization status for this application
-+ (ALAuthorizationStatus)authorizationStatus NS_DEPRECATED_IOS(6_0, 9_0, "Use authorizationStatus on the shared PHPhotoLibrary from the Photos framework instead");
++ (ALAuthorizationStatus)authorizationStatus AL_DEPRECATED(6, "Use authorizationStatus on the shared PHPhotoLibrary from the Photos framework instead");
 
 // Disable retrieval and notifications for Shared Photo Streams
-+ (void)disableSharedPhotoStreamsSupport NS_DEPRECATED_IOS(6_0, 9_0, "Use the Photos framework instead");
++ (void)disableSharedPhotoStreamsSupport AL_DEPRECATED(6, "Use the Photos framework instead");
 
 @end
 
@@ -135,17 +133,17 @@
 // The userInfo may include the keys listed below, which identify specific ALAssets or ALAssetGroups that have become invalid and should be discarded. The values are NSSets of NSURLs which match the ALAssetPropertyURL and ALAssetsGroupPropertyURL properties. 
 // If the userInfo is nil, all ALAssets and ALAssetGroups should be considered invalid and discarded.
 // Modified ALAssets will be identified by the ALAssetLibraryUpdatedAssetsKey, but inserted or deleted ALAssets are identified by invalidating the containing ALAssetGroups.
-extern NSString *const ALAssetsLibraryChangedNotification NS_DEPRECATED_IOS(4_0, 9_0, "Use photoLibraryDidChange: notification from the Photos framework instead");
+extern NSString *const ALAssetsLibraryChangedNotification AL_DEPRECATED(4, "Use photoLibraryDidChange: notification from the Photos framework instead");
 
-extern NSString *const ALAssetLibraryUpdatedAssetsKey NS_DEPRECATED_IOS(6_0, 9_0, "Use changeDetailsForFetchResult: and changeDetailsForObject: to get change details via the PHChange object included on photoLibraryDidChange: from the Photos framework instead");
-extern NSString *const ALAssetLibraryInsertedAssetGroupsKey NS_DEPRECATED_IOS(6_0, 9_0, "Use changeDetailsForFetchResult: and changeDetailsForObject: to get change details via the PHChange object included on photoLibraryDidChange: from the Photos framework instead");
-extern NSString *const ALAssetLibraryUpdatedAssetGroupsKey NS_DEPRECATED_IOS(6_0, 9_0, "Use changeDetailsForFetchResult: and changeDetailsForObject: to get change details via the PHChange object included on photoLibraryDidChange: from the Photos framework instead");
-extern NSString *const ALAssetLibraryDeletedAssetGroupsKey NS_DEPRECATED_IOS(6_0, 9_0, "Use changeDetailsForFetchResult: and changeDetailsForObject: to get change details via the PHChange object included on photoLibraryDidChange: from the Photos framework instead");
+extern NSString *const ALAssetLibraryUpdatedAssetsKey AL_DEPRECATED(6, "Use changeDetailsForFetchResult: and changeDetailsForObject: to get change details via the PHChange object included on photoLibraryDidChange: from the Photos framework instead");
+extern NSString *const ALAssetLibraryInsertedAssetGroupsKey AL_DEPRECATED(6, "Use changeDetailsForFetchResult: and changeDetailsForObject: to get change details via the PHChange object included on photoLibraryDidChange: from the Photos framework instead");
+extern NSString *const ALAssetLibraryUpdatedAssetGroupsKey AL_DEPRECATED(6, "Use changeDetailsForFetchResult: and changeDetailsForObject: to get change details via the PHChange object included on photoLibraryDidChange: from the Photos framework instead");
+extern NSString *const ALAssetLibraryDeletedAssetGroupsKey AL_DEPRECATED(6, "Use changeDetailsForFetchResult: and changeDetailsForObject: to get change details via the PHChange object included on photoLibraryDidChange: from the Photos framework instead");
 
 // Errors
 
 // Constant used by NSError to distinguish errors belonging to the AssetsLibrary domain
-extern NSString *const ALAssetsLibraryErrorDomain NS_DEPRECATED_IOS(4_0, 9_0, "Use the Photos framework instead");
+extern NSString *const ALAssetsLibraryErrorDomain AL_DEPRECATED(4, "Use the Photos framework instead");
 
 // AssetsLibrary-related error codes
 enum {
@@ -167,6 +165,4 @@
     // These errors would be returned in the ALAssetsLibraryAccessFailureBlock
     ALAssetsLibraryAccessUserDeniedError =      -3311,      // Access error (user denied access request)
     ALAssetsLibraryAccessGloballyDeniedError =  -3312,      // Access error (access globally denied)
-} NS_DEPRECATED_IOS(4_0, 9_0, "Use the Photos framework instead");
-
-#endif
+} AL_DEPRECATED(4, "Use the Photos framework instead");

```