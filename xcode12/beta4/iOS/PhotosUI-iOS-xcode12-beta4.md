#PhotosUI.framework
https://github.com/xamarin/xamarin-macios/pull/9285

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHPicker.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHPicker.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHPicker.h	2020-07-17 21:41:34.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHPicker.h	2020-07-31 13:09:51.000000000 -0400
@@ -13,6 +13,17 @@
 
 @class PHPhotoLibrary;
 
+/// A mode that determines which representation an item provider should provide if multiple representations of the same asset are available for the requested type identifier or class.
+ NS_REFINED_FOR_SWIFT
+ typedef NS_ENUM(NSInteger, PHPickerConfigurationAssetRepresentationMode) {
+     /// Uses the best representation determined by the system. This may change in future releases.
+     PHPickerConfigurationAssetRepresentationModeAutomatic = 0,
+     /// Uses the current representation to avoid transcoding if possible.
+     PHPickerConfigurationAssetRepresentationModeCurrent = 1,
+     /// Uses the most compatible representation if possible.
+     PHPickerConfigurationAssetRepresentationModeCompatible = 2,
+ };
+
 /// A filter used to restrict the types \c PHPickerViewController can display.
 __attribute__((objc_subclassing_restricted))
 OS_EXPORT
@@ -42,6 +53,10 @@
 NS_REFINED_FOR_SWIFT
 @interface PHPickerConfiguration : NSObject <NSCopying>
 
+/// Preferred representation mode of selected assets. Default is \c PHPickerConfigurationAssetRepresentationModeAutomatic.
+/// @discussion Setting \c preferredAssetRepresentationMode to \c PHPickerConfigurationAssetRepresentationModeAutomatic means the best representation determined by the system will be used.
+@property (NS_NONATOMIC_IOSONLY) PHPickerConfigurationAssetRepresentationMode preferredAssetRepresentationMode;
+
 /// Maximum number of assets that can be selected. Default is 1.
 /// @discussion Setting \c selectionLimit to 0 means maximum supported by the system.
 @property (NS_NONATOMIC_IOSONLY) NSInteger selectionLimit;

```