#PhotosUI.framework

``` diff
diff -ruN /Applications/Xcode_16.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHContentEditingController.h /Applications/Xcode_16.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHContentEditingController.h
--- /Applications/Xcode_16.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHContentEditingController.h	2024-07-30 07:19:51
+++ /Applications/Xcode_16.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHContentEditingController.h	2024-08-09 08:58:20
@@ -19,6 +19,7 @@
 @class PHAdjustmentData, PHContentEditingInput, PHContentEditingOutput;
 
 // Protocol to which the principal view controller of the extension must conform.
+NS_SWIFT_UI_ACTOR
 @protocol PHContentEditingController <NSObject>
 @required
 
diff -ruN /Applications/Xcode_16.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHLivePhotoView.h /Applications/Xcode_16.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHLivePhotoView.h
--- /Applications/Xcode_16.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHLivePhotoView.h	2024-07-30 06:05:30
+++ /Applications/Xcode_16.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHLivePhotoView.h	2024-08-06 22:17:13
@@ -28,20 +28,20 @@
 typedef NS_OPTIONS(NSUInteger, PHLivePhotoBadgeOptions) {
     PHLivePhotoBadgeOptionsOverContent  = 1 << 0,               ///< Include treatments so this image can be shown directly over the content of the Live Photo
     PHLivePhotoBadgeOptionsLiveOff      = 1 << 1,               ///< To indicate that the Live Photo aspect is turned off and it will be treated as a still (e.g. for sharing)
-};
+} NS_SWIFT_SENDABLE;
 #endif
 
 typedef NS_ENUM(NSInteger, PHLivePhotoViewPlaybackStyle) {
     PHLivePhotoViewPlaybackStyleUndefined = 0,
     PHLivePhotoViewPlaybackStyleFull,
     PHLivePhotoViewPlaybackStyleHint,
-};
+} NS_SWIFT_SENDABLE;
 
 #if TARGET_OS_OSX
 typedef NS_ENUM(NSInteger, PHLivePhotoViewContentMode) {
     PHLivePhotoViewContentModeAspectFit,
     PHLivePhotoViewContentModeAspectFill,
-};
+} NS_SWIFT_SENDABLE;
 #endif
 
 OS_EXPORT
@@ -97,6 +97,7 @@
 
 
 OS_EXPORT
+NS_SWIFT_UI_ACTOR
 @protocol PHLivePhotoViewDelegate <NSObject>
 @optional
 
diff -ruN /Applications/Xcode_16.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHPicker.h /Applications/Xcode_16.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHPicker.h
--- /Applications/Xcode_16.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHPicker.h	2024-07-30 06:49:36
+++ /Applications/Xcode_16.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHPicker.h	2024-08-06 22:17:13
@@ -28,7 +28,7 @@
     PHPickerConfigurationAssetRepresentationModeCurrent = 1,
     /// Uses the most compatible representation if possible, even if transcoding is required.
     PHPickerConfigurationAssetRepresentationModeCompatible = 2,
-} API_AVAILABLE(ios(14), macos(13)) API_UNAVAILABLE(watchos) API_UNAVAILABLE(tvos);
+} NS_SWIFT_SENDABLE API_AVAILABLE(ios(14), macos(13)) API_UNAVAILABLE(watchos) API_UNAVAILABLE(tvos);
 
 /// An enum that determines how \c PHPickerViewController handles user selection.
 typedef NS_ENUM(NSInteger, PHPickerConfigurationSelection) {
@@ -40,7 +40,7 @@
     PHPickerConfigurationSelectionContinuous API_AVAILABLE(ios(17), macos(14)) API_UNAVAILABLE(watchos) = 2,
     /// Selection can be delivered continuously and uses the selection order made by the user. Selected assets are numbered.
     PHPickerConfigurationSelectionContinuousAndOrdered API_AVAILABLE(ios(17), macos(14)) API_UNAVAILABLE(watchos) = 3,
-} API_AVAILABLE(ios(15), macos(13)) API_UNAVAILABLE(watchos) API_UNAVAILABLE(tvos);
+} NS_SWIFT_SENDABLE API_AVAILABLE(ios(15), macos(13)) API_UNAVAILABLE(watchos) API_UNAVAILABLE(tvos);
 
 /// An enum that determines the mode of \c PHPickerViewController.
 typedef NS_ENUM(NSInteger, PHPickerMode) {
diff -ruN /Applications/Xcode_16.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectInfo.h /Applications/Xcode_16.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectInfo.h
--- /Applications/Xcode_16.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectInfo.h	2024-07-30 07:19:51
+++ /Applications/Xcode_16.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectInfo.h	2024-08-09 08:58:20
@@ -48,6 +48,7 @@
  are inmutable and the class cannot be instatiated by an extension directly.
  */
 OS_EXPORT
+NS_SWIFT_SENDABLE
 @interface PHProjectInfo : NSObject <NSSecureCoding>
 
 /// Source from which the project was created.
@@ -95,7 +96,7 @@
     PHProjectSectionTypeCover = 1,
     PHProjectSectionTypeContent = 2,
     PHProjectSectionTypeAuxiliary = 3,
-} NS_SWIFT_NAME(PHProjectSection.SectionType);
+} NS_SWIFT_SENDABLE NS_SWIFT_NAME(PHProjectSection.SectionType);
 
 
 /**
@@ -108,6 +109,7 @@
  - if user creates a project from an existing Apple Book, Card, or Calendar, the sections provided in the project info will exactly match the pagination in that project (e.g., one section per page in a book).
  */
 OS_EXPORT
+NS_SWIFT_SENDABLE
 @interface PHProjectSection : NSObject <NSSecureCoding>
 
 /**
@@ -135,6 +137,7 @@
  only one is intended to be used in a project based on the amount of content detail desired.
  */
 OS_EXPORT
+NS_SWIFT_SENDABLE
 @interface PHProjectSectionContent : NSObject <NSSecureCoding>
 
 /// Array of asset, text, or journal entry elements contained in the content.
@@ -171,6 +174,7 @@
  properties of any element in an instance of PHProjectSectionContent.
  */
 OS_EXPORT
+NS_SWIFT_SENDABLE
 @interface PHProjectElement : NSObject <NSSecureCoding>
 
 /**
@@ -254,6 +258,7 @@
  then using the fetchAssetsWithLocalIdentifiers:options: class method defined in PHAsset.h.
  */
 OS_EXPORT
+NS_SWIFT_SENDABLE
 @interface PHProjectAssetElement : PHProjectElement <NSSecureCoding>
 
 /**
@@ -295,7 +300,7 @@
     PHProjectTextElementTypeBody = 0,
     PHProjectTextElementTypeTitle,
     PHProjectTextElementTypeSubtitle,
-} NS_SWIFT_NAME(PHProjectTextElement.ElementType);
+} NS_SWIFT_SENDABLE NS_SWIFT_NAME(PHProjectTextElement.ElementType);
 
 /**
  A PHProjectTextElement object represents formatted, positioned text that should be considered
@@ -303,6 +308,7 @@
  Memory header view. For projects created from Apple Book, Card, and Calendar projects, text appearing on any page. 
  */
 OS_EXPORT
+NS_SWIFT_SENDABLE
 @interface PHProjectTextElement : PHProjectElement <NSSecureCoding>
 
 /// Unformatted, raw string for the text element
@@ -322,6 +328,7 @@
  be included for projects created from existing Apple Calendar projects.
  */
 OS_EXPORT
+NS_SWIFT_SENDABLE
 @interface PHProjectJournalEntryElement : PHProjectElement <NSSecureCoding>
 
 /// Date to which the provided asset and/or text pertain
@@ -342,6 +349,7 @@
  In general, these will only be included for projects created from existing Apple Print Product projects.
  */
 OS_EXPORT
+NS_SWIFT_SENDABLE
 @interface PHProjectMapElement : PHProjectElement <NSSecureCoding>
 /// The type of the map in the project.
 @property (nonatomic, readonly) MKMapType mapType;
diff -ruN /Applications/Xcode_16.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectTypeDescription.h /Applications/Xcode_16.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectTypeDescription.h
--- /Applications/Xcode_16.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectTypeDescription.h	2024-07-30 07:19:51
+++ /Applications/Xcode_16.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectTypeDescription.h	2024-08-09 08:58:20
@@ -18,6 +18,7 @@
  -[PHProjectExtensionController typeDescriptionDataSourceForCategory:invalidator:].
  The info includes a type, localized title, localized (attributed) description, image and optional subtype descriptions.
  */
+NS_SWIFT_SENDABLE
 @interface PHProjectTypeDescription : NSObject <NSSecureCoding>
 
 /// Identifier for the project type info. These should be added to the extensible string enum defined in PhotosUITypes.h.

```