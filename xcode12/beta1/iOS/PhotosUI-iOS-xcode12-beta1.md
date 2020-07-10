#PhotosUI.framework
https://github.com/xamarin/xamarin-macios/pull/9059

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHContentEditingController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHContentEditingController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHContentEditingController.h	2020-05-02 22:41:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHContentEditingController.h	2020-06-18 10:42:48.000000000 -0400
@@ -10,7 +10,7 @@
 #import <UIKit/UIImage.h>
 
 NS_ASSUME_NONNULL_BEGIN
-API_AVAILABLE_BEGIN(macos(10.11), ios(8)) API_UNAVAILABLE_BEGIN(macCatalyst)
+API_AVAILABLE_BEGIN(macos(10.11), ios(8), macCatalyst(14))
 
 @class PHAdjustmentData, PHContentEditingInput, PHContentEditingOutput;
 
@@ -35,5 +35,5 @@
 
 @end
 
-API_AVAILABLE_END API_UNAVAILABLE_END
+API_AVAILABLE_END
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHPhotoLibrary+PhotosUISupport.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHPhotoLibrary+PhotosUISupport.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHPhotoLibrary+PhotosUISupport.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHPhotoLibrary+PhotosUISupport.h	2020-06-18 10:42:48.000000000 -0400
@@ -0,0 +1,31 @@
+//
+//  PHPhotoLibrary+PhotosUISupport.h
+//  PhotosUI
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Photos/Photos.h>
+
+@class UIViewController;
+
+API_AVAILABLE_BEGIN(ios(14))
+API_UNAVAILABLE_BEGIN(macos, tvos, watchos)
+NS_ASSUME_NONNULL_BEGIN
+
+@interface PHPhotoLibrary (PhotosUISupport)
+
+/**
+ @abstract Prompt the user to update their limited library selection by presenting the limited library image picker when the user has opted into limited library access mode (see \c PHAuthorizationStatusLimited )
+ @param controller The view controller that is used to present the limited library picker.
+ @discussion Use this API when the user has enabled limited photo library access to present the limited library picker and give the user a way to update their selection. If the user has not enabled limited library access mode for this application, then this method will do nothing. This should be used when disabling the automatic limited library alert prompt (by adding \c PHPhotoLibraryPreventAutomaticLimitedAccessAlert = \c YES to the application's Info.plist).  
+ 
+ Any changes applied to the limited library selection by the user will trigger a \c PHPhotoLibraryChangeObserver update that can be used to observe the changes to the selection.
+ */
+- (void)presentLimitedLibraryPickerFromViewController:(UIViewController *)controller;
+
+@end
+
+NS_ASSUME_NONNULL_END
+API_UNAVAILABLE_END // (macos, tvos, watchos)
+API_AVAILABLE_END // (ios(14))
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHPicker.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHPicker.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHPicker.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHPicker.h	2020-06-18 10:41:28.000000000 -0400
@@ -0,0 +1,125 @@
+//
+//  PHPicker.h
+//  PhotosUI
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+API_AVAILABLE_BEGIN(ios(14))
+API_UNAVAILABLE_BEGIN(macos, tvos, watchos)
+NS_ASSUME_NONNULL_BEGIN
+
+@class PHPhotoLibrary;
+
+/// A filter used to restrict the types \c PHPickerViewController can display.
+__attribute__((objc_subclassing_restricted))
+OS_EXPORT
+NS_REFINED_FOR_SWIFT
+@interface PHPickerFilter : NSObject <NSCopying>
+
+/// The filter for images.
+@property (NS_NONATOMIC_IOSONLY, class, readonly) PHPickerFilter *imagesFilter;
+
+/// The filter for videos.
+@property (NS_NONATOMIC_IOSONLY, class, readonly) PHPickerFilter *videosFilter;
+
+/// The filter for live photos.
+@property (NS_NONATOMIC_IOSONLY, class, readonly) PHPickerFilter *livePhotosFilter;
+
+/// Returns a new filter formed by OR-ing the filters in a given array.
++ (PHPickerFilter *)anyFilterMatchingSubfilters:(NSArray<PHPickerFilter *> *)subfilters;
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+@end
+
+/// A configuration for \c PHPickerViewController.
+__attribute__((objc_subclassing_restricted))
+OS_EXPORT
+NS_REFINED_FOR_SWIFT
+@interface PHPickerConfiguration : NSObject <NSCopying>
+
+/// Maximum number of assets that can be selected. Default is 1.
+/// @discussion Setting \c selectionLimit to 0 means maximum supported by the system.
+@property (NS_NONATOMIC_IOSONLY) NSInteger selectionLimit;
+
+/// Applying a filter to restrict the types that can be displayed. Default is \c nil.
+/// @discussion Setting \c filter to \c nil means all asset types can be displayed.
+@property (NS_NONATOMIC_IOSONLY, copy, nullable) PHPickerFilter *filter;
+
+/// Initializes new configuration with the \c photoLibrary the picker should use.
+- (instancetype)initWithPhotoLibrary:(PHPhotoLibrary *)photoLibrary;
+
+/// Initializes new configuration with the system photo library. This configuration never returns asset identifiers.
+- (instancetype)init;
+
+@end
+
+/// A user selected asset from \c PHPickerViewController.
+__attribute__((objc_subclassing_restricted))
+OS_EXPORT
+NS_REFINED_FOR_SWIFT
+@interface PHPickerResult : NSObject
+
+/// Representations of the selected asset.
+@property (NS_NONATOMIC_IOSONLY, readonly) NSItemProvider *itemProvider;
+
+/// Local identifier of the selected asset.
+@property (NS_NONATOMIC_IOSONLY, readonly, nullable) NSString *assetIdentifier;
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
+API_UNAVAILABLE_END // (macos, tvos, watchos)
+API_AVAILABLE_END // (ios(14))
+
+#import <UIKit/UIKit.h>
+
+API_AVAILABLE_BEGIN(ios(14))
+API_UNAVAILABLE_BEGIN(macos, tvos, watchos)
+NS_ASSUME_NONNULL_BEGIN
+
+@class PHPickerViewController;
+
+/// A set of methods that the delegate must implement to respond to \c PHPickerViewController user events.
+OS_EXPORT
+NS_REFINED_FOR_SWIFT
+@protocol PHPickerViewControllerDelegate <NSObject>
+
+/// Called when the user completes a selection or dismisses \c PHPickerViewController using the cancel button.
+/// @discussion The picker won't be automatically dismissed when this method is called.
+- (void)picker:(PHPickerViewController *)picker didFinishPicking:(NSArray<PHPickerResult *> *)results;
+
+@end
+
+/// A picker that manages the system interfaces for choosing assets from the user's photos library and delivers the results of those interactions to a delegate.
+/// @discussion \c PHPickerViewController is intended to be used as-is and does not support subclassing. The view hierarchy for the picker is private and must not be modified. A picker can only be presented once and should not be used for multiple sessions.
+__attribute__((objc_subclassing_restricted))
+OS_EXPORT
+@interface PHPickerViewController : UIViewController
+
+/// The configuration passed in during initialization.
+@property (NS_NONATOMIC_IOSONLY, copy, readonly) PHPickerConfiguration *configuration NS_REFINED_FOR_SWIFT;
+
+/// The delegate to be notified.
+@property (NS_NONATOMIC_IOSONLY, weak) id<PHPickerViewControllerDelegate> delegate NS_REFINED_FOR_SWIFT;
+
+/// Initializes new picker with the \c configuration the picker should use.
+- (instancetype)initWithConfiguration:(PHPickerConfiguration *)configuration NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT;
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+- (instancetype)initWithNibName:(nullable NSString *)nibNameOrNil bundle:(nullable NSBundle *)nibBundleOrNil NS_UNAVAILABLE;
+- (nullable instancetype)initWithCoder:(NSCoder *)coder NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
+API_UNAVAILABLE_END // (macos, tvos, watchos)
+API_AVAILABLE_END // (ios(14))
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PhotosUI.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PhotosUI.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PhotosUI.h	2020-05-02 22:39:16.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PhotosUI.h	2020-06-18 10:42:48.000000000 -0400
@@ -15,5 +15,8 @@
 #import <PhotosUI/PHContentEditingController.h>
 #import <PhotosUI/PHEditingExtensionContext.h>
 
+#import <PhotosUI/PHPicker.h>
+#import <PhotosUI/PHPhotoLibrary+PhotosUISupport.h>
 
-#endif
+
+#endif // PhotosUI_PhotosUI_h

```