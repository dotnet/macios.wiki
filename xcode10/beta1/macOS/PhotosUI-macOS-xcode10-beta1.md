#PhotosUI.framework
https://github.com/xamarin/xamarin-macios/pull/4371

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectExtensionContext.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectExtensionContext.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectExtensionContext.h	2018-02-26 22:49:07.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectExtensionContext.h	2018-05-22 20:45:37.000000000 -0700
@@ -8,9 +8,10 @@
 
 #import <Foundation/NSExtensionContext.h>
 
+@class PHAsset;
 @class PHPhotoLibrary;
 @class PHProject;
-@class PHFetchOptions;
+@class PHProjectInfo;
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -24,6 +25,28 @@
 @property (nonatomic, readonly) PHPhotoLibrary *photoLibrary;
 @property (nonatomic, readonly) PHProject *project;
 
+/**
+ Invokes the Photos Editor for the given asset.
+ @param asset The asset to edit.
+ @note The extension should observe library changes to get notified when assets are changed/edited.
+ @see PHPhotoLibraryChangeObserver
+ */
+- (void)showEditorForAsset:(PHAsset *)asset API_AVAILABLE(macos(10.14));
+
+
+/**
+ Creates an updated PHProjectInfo from the given projectInfo and the current assets in the PHProject.
+ If the existingProjectInfo is not nil the extension sections will be update to reflect any deletions from the
+ photo library and a new section is appended for any assets in the project which weren't referenced in existingProjectInfo.
+ @param existingProjectInfo PHProjectInfo to update.
+                            If existingProjectInfo is nil a new PHProjectInfo will be created from all assets in the PHProject.
+ @param completion          Completion block that is called with the update result.
+                            updatedProjectInfo is the updated project info, if the update was cancelled it might be nil.
+ @return NSProgress which can be observed, if it's canceled the original project info is returned.
+ */
+- (NSProgress *)updatedProjectInfoFromProjectInfo:(nullable PHProjectInfo *)existingProjectInfo
+                                       completion:(void(^)(PHProjectInfo * _Nullable updatedProjectInfo))completion API_AVAILABLE(macos(10.14));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectExtensionController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectExtensionController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectExtensionController.h	2018-02-26 22:49:07.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectExtensionController.h	2018-05-22 20:45:37.000000000 -0700
@@ -5,12 +5,10 @@
 //  Copyright © 2017 Apple. All rights reserved.
 //
 
-#import <Foundation/Foundation.h>
-
+#import <PhotosUI/PHProjectTypeDescriptionDataSource.h>
 
 @class PHProjectInfo;
 @class PHProjectExtensionContext;
-@class PHProjectTypeDescription;
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -25,31 +23,44 @@
 @optional
 
 /**
- Extensions can define any number of project types which are displayed to the user as choices in the Photos app upon initial project creation. To enable this
- entry point into the extension the Info.plist must include this key/value in it's NSExtensionAttributes dictionary:
+ Extensions can define any number of project types which are displayed to the user as choices in the Photos app upon
+ initial project creation. To enable this entry point into the extension the Info.plist must include this key/value in
+ its NSExtensionAttributes dictionary:
     PHProjectExtensionDefinesProjectTypes: YES
- Once enabled, Photos will first ask the extension for its list of supported project types. The option selected by the user on project creation will be
- passed to the extension as an attribute of PHProjectInfo.
+ Once enabled, Photos will first ask the extension for its list of supported project types.
+ The option selected by the user on project creation will be passed to the extension as an attribute of PHProjectInfo.
+ 
+ DEPRECATED implement -[PHProjectExtensionController typeDescriptionDataSourceForCategory:invalidator:] instead.
  */
-@property (nonatomic, readonly, copy) NSArray<PHProjectTypeDescription *> *supportedProjectTypes;
+@property (nonatomic, readonly, copy) NSArray<PHProjectTypeDescription *> *supportedProjectTypes
+API_DEPRECATED_WITH_REPLACEMENT("-typeDescriptionDataSourceForCategory:invalidator:", macos(10.13, 10.14));
 
+/**
+ Extensions can define any number of project types which are displayed to the user as choices in the Photos app upon
+ initial project creation. To enable this entry point into the extension, the Info.plist must include this key/value in
+ its NSExtensionAttributes dictionary:
+    PHProjectExtensionDefinesProjectTypes: YES
+ The data source is strongly referenced by the system until it is no longer needed.
+ @param category is the category in which the user selected the extension.
+ @param invalidator is an object that can be used to invalidate information returned from the data source
+ */
+- (id<PHProjectTypeDescriptionDataSource>)typeDescriptionDataSourceForCategory:(PHProjectCategory)category
+                                                                   invalidator:(id<PHProjectTypeDescriptionInvalidator>)invalidator API_AVAILABLE(macos(10.14));
 
 #pragma mark - Extension Lifecycle
 
 @required
 
-// Called the first time a project is created.
+/// Called the first time a project is created.
 - (void)beginProjectWithExtensionContext:(PHProjectExtensionContext *)extensionContext projectInfo:(PHProjectInfo *)projectInfo completion:(void (^)(NSError * _Nullable ))completion;
 
-// Called anytime the user returns to a project that was previously created.
+/// Called anytime the user returns to a project that was previously created.
 - (void)resumeProjectWithExtensionContext:(PHProjectExtensionContext *)extensionContext completion:(void (^)(NSError * _Nullable ))completion;
 
-// Called when a user is switching away from the project or before Photos terminates the extension.
-// The receiver should persist any state data to using PHProjectChangeRequest, then call the completion handler.
+/// Called when a user is switching away from the project or before Photos terminates the extension.
+/// The receiver should persist any state data to using PHProjectChangeRequest, then call the completion handler.
 - (void)finishProjectWithCompletionHandler:(void (^)(void))completion;
 
-
 @end
 
-
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectInfo.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectInfo.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectInfo.h	2018-02-26 22:49:07.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectInfo.h	2018-05-22 20:45:37.000000000 -0700
@@ -7,6 +7,7 @@
 
 #import <Foundation/Foundation.h>
 #import <PhotosUI/PhotosUITypes.h>
+#import <MapKit/MapKit.h>
 
 @class PHCloudIdentifier;
 @class PHProjectSection;
@@ -45,7 +46,7 @@
 NS_CLASS_AVAILABLE_MAC(10_13)
 @interface PHProjectInfo : NSObject <NSSecureCoding>
 
-// Source from which the project was created.
+/// Source from which the project was created.
 @property (nonatomic, readonly) PHProjectCreationSource creationSource;
 
 /**
@@ -54,9 +55,22 @@
  */
 @property (nonatomic, readonly) PHProjectType projectType;
 
-// Array of project sections each containing one or more PHProjectSectionContent objects.
+/// Array of project sections each containing one or more PHProjectSectionContent objects.
 @property (nonatomic, readonly) NSArray<PHProjectSection *> *sections;
 
+
+/**
+ The following properties are only used when the user creates a new project from an existing Apple Print Product.
+ */
+/// YES if the source project had branding enabled.
+@property (nonatomic, readonly) BOOL brandingEnabled API_AVAILABLE(macos(10.14));
+/// YES if the source project had page numbers enabled.
+@property (nonatomic, readonly) BOOL pageNumbersEnabled API_AVAILABLE(macos(10.14));
+/// The product identifier of the originating Apple Print Product.
+@property (nonatomic, readonly, nullable) NSString *productIdentifier API_AVAILABLE(macos(10.14));
+/// The product theme identifier of the originating Apple Print Product.
+@property (nonatomic, readonly, nullable) NSString *themeIdentifier API_AVAILABLE(macos(10.14));
+
 // PHProjectInfo cannot be directly instantiated.
 - (instancetype)init NS_UNAVAILABLE;
 + (instancetype)new NS_UNAVAILABLE;
@@ -99,10 +113,10 @@
  */
 @property (nonatomic, readonly) NSArray<PHProjectSectionContent *> *sectionContents;
 
-// The intended usage of the section (e.g., cover, content, auxiliary)
+/// The intended usage of the section (e.g., cover, content, auxiliary)
 @property (nonatomic, readonly) PHProjectSectionType sectionType;
 
-// Title for the section (e.g., a Moment name or a general geographical location), might be an empty string.
+/// Title for the section (e.g., a Moment name or a general geographical location), might be an empty string.
 @property (nonatomic, readonly) NSString *title;
 
 // PHProjectSection cannot be directly instantiated.
@@ -119,7 +133,7 @@
 NS_CLASS_AVAILABLE_MAC(10_13)
 @interface PHProjectSectionContent : NSObject <NSSecureCoding>
 
-// Array of asset, text, or journal entry elements contained in the content.
+/// Array of asset, text, or journal entry elements contained in the content.
 @property (nonatomic, readonly) NSArray<__kindof PHProjectElement *> *elements;
 
 /**
@@ -130,12 +144,18 @@
  */
 @property (nonatomic, readonly) NSInteger numberOfColumns;
 
-// Overall aspect ratio of the full content layout (width/height) to enable faithful replication in the project's layout.
+/// Overall aspect ratio of the full content layout (width/height) to enable faithful replication in the project's layout.
 @property (nonatomic, readonly) double aspectRatio;
 
-// Convenience for getting a single array of all cloud asset identifiers referenced in the content without needing to enumerate elements.
+/// Convenience for getting a single array of all cloud asset identifiers referenced in the content without needing to enumerate elements.
 @property (nonatomic, readonly) NSArray<PHCloudIdentifier *> *cloudAssetIdentifiers;
 
+/**
+ Background color of the section content.
+ This property is only used when the user creates a new project from an existing Apple Print Product
+ */
+@property (nonatomic, readonly, nullable) NSColor *backgroundColor API_AVAILABLE(macos(10.14));
+
 // PHProjectSectionContent cannot be directly instantiated.
 - (instancetype)init NS_UNAVAILABLE;
 + (instancetype)new NS_UNAVAILABLE;
@@ -195,6 +215,7 @@
 
 /**
  Significance of the regionOfInterest in the overall project context is provided as a weight score.
+ All regions of interest with the same identifier in the project have the same weight.
  For projects doing things like animation or transition between assets, focusing on the highest weighted
  regions of interest will ensure that the presentation represents something that is most meaningful to the user.
  Value range is a double between 0.0 and 1.0.
@@ -203,6 +224,15 @@
 @property (nonatomic, readonly) double weight;
 
 /**
+ Quality of the represented region of interest in the asset.
+ Different regions of interest with the same identifier may have different quality values.
+ If the project wants to decide between multiple assets containing the same region of interest,
+ the quality score can be used to pick the best representation of the region of interest.
+ Value range is a double between 0.0 and 1.0.
+ */
+@property (nonatomic, readonly) double quality API_AVAILABLE(macos(10.14));
+
+/**
  Identifier of the region of interest. Regions representing the same person or object will have
  the same identifier across multiple assets.
  */
@@ -228,7 +258,7 @@
  */
 @property (nonatomic, readonly) PHCloudIdentifier *cloudAssetIdentifier;
 
-// If a user has explicitly annotated an asset (e.g., caption) that value will be provided in this property.
+/// If a user has explicitly annotated an asset (e.g., caption) that value will be provided in this property.
 @property (nonatomic, readonly) NSString *annotation;
 
 /**
@@ -247,9 +277,16 @@
  */
 @property (nonatomic, readonly) NSArray<PHProjectRegionOfInterest *> *regionsOfInterest;
 
+/**
+ The following properties are only used when the user creates a new project from an existing Apple Print Product.
+ */
+/// YES if the asset was presented horizontally flipped in the originating project.
+@property (nonatomic, readonly) BOOL horizontallyFlipped API_AVAILABLE(macos(10.14));
+/// YES if the asset was presented vertically flipped in the originating project.
+@property (nonatomic, readonly) BOOL verticallyFlipped API_AVAILABLE(macos(10.14));
 @end
 
-// Options for PHProjectTextElementType
+/// Options for PHProjectTextElementType
 typedef NS_ENUM(NSInteger, PHProjectTextElementType) {
     PHProjectTextElementTypeBody = 0,
     PHProjectTextElementTypeTitle,
@@ -264,7 +301,7 @@
 NS_CLASS_AVAILABLE_MAC(10_13)
 @interface PHProjectTextElement : PHProjectElement <NSSecureCoding>
 
-// Unformatted, raw string for the text element
+/// Unformatted, raw string for the text element
 @property (nonatomic, readonly) NSString *text;
 
 /**
@@ -283,14 +320,31 @@
 NS_CLASS_AVAILABLE_MAC(10_13)
 @interface PHProjectJournalEntryElement : PHProjectElement <NSSecureCoding>
 
-// date to which the provided asset and/or text pertain
+/// Date to which the provided asset and/or text pertain
 @property (nonatomic, readonly) NSDate *date;
 
-// representative asset, if any, for that date
+/// Representative asset, if any, for that date.
 @property (nonatomic, readonly, nullable) PHProjectAssetElement *assetElement;
 
-// descriptive text (e.g., "Mom's Birthday") for that date
+/// Descriptive text (e.g., "Mom's Birthday") for that date.
 @property (nonatomic, readonly, nullable) PHProjectTextElement *textElement;
 @end
 
+/**
+ A PHProjectMapElement object representing a map with annotations.
+ In general, these will only be included for projects created from existing Apple Print Product projects.
+ */
+API_AVAILABLE(macos(10.14))
+@interface PHProjectMapElement : PHProjectElement <NSSecureCoding>
+/// The type of the map in the project.
+@property (nonatomic, readonly) MKMapType mapType;
+
+@property (nonatomic, readonly) CLLocationCoordinate2D centerCoordinate;
+@property (nonatomic, readonly) CLLocationDirection heading;
+@property (nonatomic, readonly) CGFloat pitch;
+@property (nonatomic, readonly) CLLocationDistance altitude;
+
+@property (nonatomic, copy, readonly) NSArray<id<MKAnnotation>> *annotations;
+@end
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectTypeDescription.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectTypeDescription.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectTypeDescription.h	2018-02-26 22:49:07.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectTypeDescription.h	2018-05-22 20:45:37.000000000 -0700
@@ -12,32 +12,72 @@
 
 /**
  A PHProjectTypeDescription object represents one project type choice in the project picker that is presented
- to a user when creating a project via a project extension. An array of these objects is returned by the extenion in the
- -[PHProjectExtensionController supportedProjectTypes] method. The info includes a type, localized title, description, image and optional subtype descriptions.
+ to a user when creating a project via a project extension.
+ These objects are returned from the PHProjectTypeDescriptionDataSource object returned from
+ -[PHProjectExtensionController typeDescriptionDataSourceForCategory:invalidator:].
+ The info includes a type, localized title, localized (attributed) description, image and optional subtype descriptions.
  */
+API_AVAILABLE(macos(10.13))
 @interface PHProjectTypeDescription : NSObject <NSSecureCoding>
 
-// Identifier for the project type info. These should be added to the extensible string enum defined in PhotosUITypes.h.
+/// Identifier for the project type info. These should be added to the extensible string enum defined in PhotosUITypes.h.
 @property (nonatomic, copy, readonly) PHProjectType projectType;
 
-// Localized title and description of the project type to be displayed to the user. The title is required, but description is optional.
+/// Localized title and description of the project type to be displayed to the user. The title is required, but description is optional.
 @property (nonatomic, copy, readonly) NSString *localizedTitle;
 @property (nonatomic, copy, readonly, nullable) NSString *localizedDescription;
+@property (nonatomic, copy, readonly, nullable) NSAttributedString *localizedAttributedDescription API_AVAILABLE(macos(10.14));
 
-// Optional image to be associated with the project type in the picker; PNG images are recommended.
+/// Optional image to be associated with the project type in the picker; PNG images are recommended.
 @property (nonatomic, copy, readonly, nullable) NSImage *image;
 
-// Array of type descriptions for subtype descriptions, may be empty.
+/// Array of type descriptions for subtype descriptions, may be empty.
 @property (nonatomic, copy, readonly) NSArray<PHProjectTypeDescription *> *subtypeDescriptions;
 
-// Designated initializer.
-- (instancetype)initWithProjectType:(PHProjectType)projectType title:(NSString *)localizedTitle description:(nullable NSString *)localizedDescription image:(nullable NSImage *)image subtypeDescriptions:(NSArray<PHProjectTypeDescription *> *)subtypeDescriptions NS_DESIGNATED_INITIALIZER;
-
-// Convenience initializer without subtype descriptions.
-- (instancetype)initWithProjectType:(PHProjectType)projectType title:(NSString *)localizedTitle description:(nullable NSString *)localizedDescription image:(nullable NSImage *)image;
+/// For spase instances canProvideSubtypes is an indicator if subtypes can be fetched from the data source.
+/// If subtypeDescriptions is not empty it will also return YES.
+@property (nonatomic, readonly) BOOL canProvideSubtypes API_AVAILABLE(macos(10.14));
+
+
+/// Designated initalizer for instances with the full subtype hierarchy upfront.
+- (instancetype)initWithProjectType:(PHProjectType)projectType
+                              title:(NSString *)localizedTitle
+                        description:(nullable NSString *)localizedDescription
+                              image:(nullable NSImage *)image
+                subtypeDescriptions:(NSArray<PHProjectTypeDescription *> *)subtypeDescriptions NS_DESIGNATED_INITIALIZER;
+
+/// Designated initalizer for instances with the full subtype hierarchy upfront and
+/// an attributed string for the description text.
+- (instancetype)initWithProjectType:(PHProjectType)projectType
+                              title:(NSString *)localizedTitle
+              attributedDescription:(nullable NSAttributedString *)localizedAttributedDescription
+                              image:(nullable NSImage *)image
+                subtypeDescriptions:(NSArray<PHProjectTypeDescription *> *)subtypeDescriptions NS_DESIGNATED_INITIALIZER API_AVAILABLE(macos(10.14));
+
+/// Convenience initializer without subtype descriptions.
+- (instancetype)initWithProjectType:(PHProjectType)projectType
+                              title:(NSString *)localizedTitle
+                        description:(nullable NSString *)localizedDescription
+                              image:(nullable NSImage *)image;
+
+
+/// Designated initalizer for instances with lazily fetched subtypes.
+- (instancetype)initWithProjectType:(PHProjectType)projectType
+                              title:(NSString *)localizedTitle
+                        description:(nullable NSString *)localizedDescription
+                              image:(nullable NSImage *)image
+                 canProvideSubtypes:(BOOL)canProvideSubtypes NS_DESIGNATED_INITIALIZER API_AVAILABLE(macos(10.14));
+/// Designated initalizer for instances with lazily fetched subtypes and
+/// an attributed string for the description text.
+- (instancetype)initWithProjectType:(PHProjectType)projectType
+                              title:(NSString *)localizedTitle
+              attributedDescription:(nullable NSAttributedString *)localizedAttributedDescription
+                              image:(nullable NSImage *)image
+                 canProvideSubtypes:(BOOL)canProvideSubtypes NS_DESIGNATED_INITIALIZER API_AVAILABLE(macos(10.14));
 
 - (instancetype)init NS_UNAVAILABLE;
 + (instancetype)new NS_UNAVAILABLE;
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectTypeDescriptionDataSource.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectTypeDescriptionDataSource.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectTypeDescriptionDataSource.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectTypeDescriptionDataSource.h	2018-05-22 20:45:37.000000000 -0700
@@ -0,0 +1,68 @@
+//
+//  PHProjectTypeDescriptionDataSource.h
+//  PhotosUI
+//
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#import <PhotosUI/PHProjectTypeDescription.h>
+
+NS_ASSUME_NONNULL_BEGIN
+API_AVAILABLE(macos(10.14))
+@protocol PHProjectTypeDescriptionDataSource <NSObject>
+@required
+/**
+ Called to get the root level project type descriptions and for any PHProjectTypeDescriptions that promised
+ subtypes with canProvideSubtypes == YES
+ @param projectType PHProjectTypeUndefined when fetching the root level.
+                    Or the type of project types that promised to provide subtypes.
+ @return An array of subtype descriptions for the projectType.
+ */
+- (NSArray<PHProjectTypeDescription *> *)subtypesForProjectType:(PHProjectType)projectType;
+
+/**
+ Called to fetch the updated project type description for previously invalidated project types.
+ @praram projectType The previously invalidated project type.
+ @return Return the current PHProjectTypeDescription for the given project type.
+         The returned PHProjectTypeDescription's projectType has to be equal to the given projectType.
+ */
+- (nullable PHProjectTypeDescription *)typeDescriptionForProjectType:(PHProjectType)projectType;
+
+/**
+ Called to fetch the footer text for the subtypes of the given projectType
+ @param projectType PHProjectTypeUndefined for root level, when showing subtypes
+                    it's the parent project type of the currently visible subtype descriptions.
+ @return  Return a footer text for the projectType.
+ */
+- (nullable NSAttributedString *)footerTextForSubtypesOfProjectType:(PHProjectType)projectType;
+
+@optional
+/**
+ Called by the system when the data source is no longer needed.
+ After this call the data source is no longer strongly referenced by the extension context.
+ */
+- (void)extensionWillDiscardDataSource;
+
+@end
+
+API_AVAILABLE(macos(10.14))
+@protocol PHProjectTypeDescriptionInvalidator <NSObject>
+@required
+
+/**
+ Invalidate the properties of the PHProjectTypeDescription with projectType.
+ If you call this method for other project types than PHProjectTypeUndefined you have to
+ implement -[PHProjectTypeDescriptionDataSource typeDescriptionForProjectType:] accordingly.
+ @param projectType The project type to invalidate.
+                    Use PHProjectTypeUndefined to invalidate the root level.
+ */
+- (void)invalidateTypeDescriptionForProjectType:(PHProjectType)projectType;
+/**
+ Invalidate the footer text for the subtypes of the given projectType.
+ @param projectType The project type of the level to invalidate.
+                    Use PHProjectTypeUndefined to invalidate the root level footer text.
+ */
+- (void)invalidateFooterTextForSubtypesOfProjectType:(PHProjectType)projectType;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PhotosUI.apinotes /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PhotosUI.apinotes
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PhotosUI.apinotes	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PhotosUI.apinotes	2018-05-22 20:39:30.000000000 -0700
@@ -0,0 +1,31 @@
+
+Name: PhotosUI
+Protocols:
+
+  - Name: PHProjectExtensionController
+    Methods:
+      - Selector: "typeDescriptionDataSourceForCategory:invalidator:"
+        MethodKind: Instance
+        SwiftName: "typeDescriptionDataSource(for:invalidator:)"
+
+  - Name: PHProjectTypeDescriptionDataSource
+    Methods:
+      - Selector: "subtypesForProjectType:"
+        MethodKind: Instance
+        SwiftName: "subtypes(for:)"
+      - Selector: "typeDescriptionForProjectType:"
+        MethodKind: Instance
+        SwiftName: "typeDescription(for:)"
+      - Selector: "footerTextForSubtypesOfProjectType:"
+        MethodKind: Instance
+        SwiftName: "footerText(forSubtypesOf:)"
+
+  - Name: PHProjectTypeDescriptionInvalidator
+    Methods:
+      - Selector: "invalidateTypeDescriptionForProjectType:"
+        MethodKind: Instance
+        SwiftName: "invalidateTypeDescription(for:)"
+      - Selector: "invalidateFooterTextForSubtypesOfProjectType:"
+        MethodKind: Instance
+        SwiftName: "invalidateFooterText(forSubtypesOf:)"
+
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PhotosUITypes.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PhotosUITypes.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PhotosUITypes.h	2018-02-26 22:49:07.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PhotosUITypes.h	2018-05-22 20:45:37.000000000 -0700
@@ -5,9 +5,38 @@
 //  Copyright © 2017 Apple. All rights reserved.
 //
 
+#import <Foundation/Foundation.h>
 
 /**
  Extensible enumerator for PHProjectType. See PHProjectExtensionController.h for more information.
  */
 typedef NSString * PHProjectType NS_EXTENSIBLE_STRING_ENUM;
 extern PHProjectType const PHProjectTypeUndefined	API_AVAILABLE(macos(10.13));
+
+/**
+ Extensible enumerator for PHProjectCategory.
+ Add a PHProjectCategory key to the NSExtensionAttributes dictionary of your project extension's Info.plist.
+ The value for the key should be an array which can contain any of the PHProjectCategory values declared in this framework.
+ 
+ Sample exerpt from an extension's Info.plist:
+ <!-- […] -->
+ <key>NSExtension</key>
+ <dict>
+     <key>NSExtensionAttributes</key>
+     <dict>
+         <key>PHProjectCategory</key>
+         <array>
+             <string>book</string>
+             <string>card</string>
+         </array>
+     </dict>
+ <!-- […] -->
+ */
+typedef NSString * PHProjectCategory NS_TYPED_ENUM;
+extern PHProjectCategory const PHProjectCategoryBook API_AVAILABLE(macos(10.14)); // value: book
+extern PHProjectCategory const PHProjectCategoryCalendar API_AVAILABLE(macos(10.14)); // value: calendar
+extern PHProjectCategory const PHProjectCategoryCard API_AVAILABLE(macos(10.14)); // value: card
+extern PHProjectCategory const PHProjectCategoryPrints API_AVAILABLE(macos(10.14)); // value: prints
+extern PHProjectCategory const PHProjectCategorySlideshow API_AVAILABLE(macos(10.14)); // value: slideshow
+extern PHProjectCategory const PHProjectCategoryWallDecor API_AVAILABLE(macos(10.14)); // value: walldecor
+extern PHProjectCategory const PHProjectCategoryOther API_AVAILABLE(macos(10.14)); // value: other

```