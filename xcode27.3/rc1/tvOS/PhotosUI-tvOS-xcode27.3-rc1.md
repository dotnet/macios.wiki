#PhotosUI.framework

https://github.com/dotnet/macios/pull/27646

The changed Photos picker APIs remain unavailable on tvOS.

``` diff
diff -ruN /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHPicker.h /Applications/Xcode_27.3.0-rc.1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHPicker.h
--- /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHPicker.h	2026-11-17 11:25:57
+++ /Applications/Xcode_27.3.0-rc.1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHPicker.h	2026-12-07 16:52:51
@@ -64,8 +64,8 @@
     PHPickerCapabilitiesSelectionActions = 1 << 3,
     /// The intervention UI explaining potential risks for kids or teens if a sensitive asset is selected. Analysis and intervention will only be performed if "Communication Safety" is enabled in ScreenTime.
     PHPickerCapabilitiesSensitivityAnalysisIntervention = 1 << 4,
-    /// Automatically updates the modal in presentation (interactive dismissal) state.
-    PHPickerCapabilitiesAutomaticModalInPresentation API_AVAILABLE(ios(27.3), macos(27.3), visionos(27.3)) = 1 << 5,
+    /// Automatically updates the interactive dismissal state.
+    PHPickerCapabilitiesAutomaticInteractiveDismissal API_AVAILABLE(ios(27.3), macos(27.3), visionos(27.3)) = 1 << 5,
     /// Automatically updates the preferred content size.
     PHPickerCapabilitiesAutomaticPreferredContentSize API_AVAILABLE(ios(27.3), macos(27.3), visionos(27.3)) = 1 << 6,
     /// The sidebar for navigation.
@@ -87,19 +87,19 @@
 } API_AVAILABLE(ios(27), macos(27), visionos(27)) API_UNAVAILABLE(watchos, tvos);
 
 /// An enum that determines the minimum length for the thumbnail.
-typedef NS_ENUM(NSInteger, PHPickerResultThumbnailSize) {
+typedef NS_ENUM(NSInteger, PHPickerThumbnailSize) {
     /// Minimum length is about 100 pixels.
-    PHPickerResultThumbnailSizeSmall = 1,
+    PHPickerThumbnailSizeSmall = 1,
     /// Minimum length is about 360 pixels.
-    PHPickerResultThumbnailSizeStandard = 2,
-} NS_SWIFT_SENDABLE API_AVAILABLE(ios(27.3), macos(27.3), visionos(27.3)) API_UNAVAILABLE(watchos, tvos);
+    PHPickerThumbnailSizeStandard = 2,
+} API_AVAILABLE(ios(27.3), macos(27.3), visionos(27.3)) API_UNAVAILABLE(watchos, tvos);
 
 /// An enum that determines the primary button type for the picker.
 typedef NS_ENUM(NSInteger, PHPickerPrimaryButtonType) {
     /// The system chooses the primary button based on context.
     PHPickerPrimaryButtonTypeAutomatic = 0,
     /// No primary button is shown.
-    PHPickerPrimaryButtonTypeNone NS_SWIFT_NAME(hidden) = 1,
+    PHPickerPrimaryButtonTypeHidden = 1,
     /// An "Add" button.
     PHPickerPrimaryButtonTypeAdd = 2,
     /// A "Done" button.
@@ -114,14 +114,14 @@
     PHPickerPrimaryButtonTypeChoose = 7,
     /// A "Continue" button.
     PHPickerPrimaryButtonTypeContinue = 8,
-} NS_SWIFT_SENDABLE API_AVAILABLE(ios(27.3), macos(27.3), visionos(27.3)) API_UNAVAILABLE(watchos, tvos);
+} API_AVAILABLE(ios(27.3), macos(27.3), visionos(27.3)) API_UNAVAILABLE(watchos, tvos);
 
 /// An enum that determines the secondary button type for the picker.
 typedef NS_ENUM(NSInteger, PHPickerSecondaryButtonType) {
     /// The system chooses the secondary button based on context.
     PHPickerSecondaryButtonTypeAutomatic = 0,
     /// No secondary button is shown.
-    PHPickerSecondaryButtonTypeNone NS_SWIFT_NAME(hidden) = 1,
+    PHPickerSecondaryButtonTypeHidden = 1,
     /// A "Cancel" button.
     PHPickerSecondaryButtonTypeCancel = 2,
     /// A "Back" button.
@@ -130,7 +130,7 @@
     PHPickerSecondaryButtonTypeClose = 4,
     /// A "Clear" button that clears the current selection.
     PHPickerSecondaryButtonTypeClear = 5,
-} NS_SWIFT_SENDABLE API_AVAILABLE(ios(27.3), macos(27.3), visionos(27.3)) API_UNAVAILABLE(watchos, tvos);
+} API_AVAILABLE(ios(27.3), macos(27.3), visionos(27.3)) API_UNAVAILABLE(watchos, tvos);
 
 NS_ASSUME_NONNULL_END
 
@@ -205,6 +205,9 @@
 /// The filter for media with a landscape aspect ratio.
 @property (nonatomic, class, readonly) PHPickerFilter *landscapeAspectRatioFilter API_AVAILABLE(ios(27.3), macos(27.3), visionos(27.3));
 
+/// The filter for media with a portrait aspect ratio.
+@property (nonatomic, class, readonly) PHPickerFilter *portraitAspectRatioFilter API_AVAILABLE(ios(27.3), macos(27.3), visionos(27.3));
+
 /// Returns a new filter based on the asset playback style.
 + (PHPickerFilter *)playbackStyleFilter:(PHAssetPlaybackStyle)playbackStyle API_AVAILABLE(ios(15));
 
@@ -358,10 +361,10 @@
 /// The local identifier of the selected asset.
 @property (nonatomic, readonly, nullable) NSString *assetIdentifier API_UNAVAILABLE(watchos);
 
-/// Returns a thumbnail using the provided \c PHPickerResultThumbnailSize.
+/// Returns a thumbnail using the provided \c PHPickerThumbnailSize.
 /// @param preferredSize A size recommendation for the thumbnail.
-/// @param resultHandler Completion handler which returns the thumbnail URL and an error if there is one. The file at the URL is removed when the handler returns, so copy it to keep it.
-- (void)requestThumbnailImageURLForPreferredSize:(PHPickerResultThumbnailSize)preferredSize resultHandler:(void (^)(NSURL * _Nullable url, NSError * _Nullable error))resultHandler API_AVAILABLE(ios(27.3), macos(27.3), visionos(27.3));
+/// @param resultHandler Completion handler which returns either the thumbnail URL or an error. On success \c url is non-nil and \c error is \c nil; on failure \c url is \c nil and \c error is non-nil. The file at the URL is removed when the handler returns, so copy it to keep it.
+- (void)requestThumbnailImageURLForPreferredSize:(PHPickerThumbnailSize)preferredSize resultHandler:(void (^)(NSURL * _Nullable url, NSError * _Nullable error))resultHandler API_AVAILABLE(ios(27.3), macos(27.3), visionos(27.3));
 
 - (instancetype)init NS_UNAVAILABLE;
 

```

*Binding status update generated by GitHub Copilot.*