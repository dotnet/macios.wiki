#PhotosUI.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectExtensionContext.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectExtensionContext.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectExtensionContext.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectExtensionContext.h	2017-05-23 21:55:08.000000000 -0400
@@ -0,0 +1,29 @@
+//
+//  PHProjectExtensionContext.h
+//  PhotosUI
+//
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+
+#import <Foundation/NSExtensionContext.h>
+
+@class PHPhotoLibrary;
+@class PHProject;
+@class PHFetchOptions;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ When a Photos project extension is initialized, it is handed a PHProjectExtensionContext object.
+ This object provides the extension access to the underlying project as well as the photo library from which assets can be fetched.
+ */
+NS_CLASS_AVAILABLE_MAC(10_13)
+@interface PHProjectExtensionContext : NSExtensionContext
+
+@property (nonatomic, readonly) PHPhotoLibrary *photoLibrary;
+@property (nonatomic, readonly) PHProject *project;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectExtensionController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectExtensionController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectExtensionController.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectExtensionController.h	2017-05-23 21:55:08.000000000 -0400
@@ -0,0 +1,55 @@
+//
+//  PHProjectExtensionController.h
+//  PhotosUI
+//
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+
+@class PHProjectInfo;
+@class PHProjectExtensionContext;
+@class PHProjectTypeDescription;
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE_MAC(10_13)
+/**
+ The principal view controller for any Photos Project Extension must conform to the PHProjectExtensionController protocol.
+ Methods in this protocol define the basic lifecycle of the extension controller as well as optionally allow for
+ definition of project types supported by the extension.
+ */
+@protocol PHProjectExtensionController <NSObject>
+
+@optional
+
+/**
+ Extensions can define any number of project types which are displayed to the user as choices in the Photos app upon initial project creation. To enable this
+ entry point into the extension the Info.plist must include this key/value in it's NSExtensionAttributes dictionary:
+    PHProjectExtensionDefinesProjectTypes: YES
+ Once enabled, Photos will first ask the extension for its list of supported project types. The option selected by the user on project creation will be
+ passed to the extension as an attribute of PHProjectInfo.
+ */
+@property (nonatomic, readonly, copy) NSArray<PHProjectTypeDescription *> *supportedProjectTypes;
+
+
+#pragma mark - Extension Lifecycle
+
+@required
+
+// Called the first time a project is created.
+- (void)beginProjectWithExtensionContext:(PHProjectExtensionContext *)extensionContext projectInfo:(PHProjectInfo *)projectInfo completion:(void (^)(NSError * _Nullable ))completion;
+
+// Called anytime the user returns to a project that was previously created.
+- (void)resumeProjectWithExtensionContext:(PHProjectExtensionContext *)extensionContext completion:(void (^)(NSError * _Nullable ))completion;
+
+// Called when a user is switching away from the project or before Photos terminates the extension.
+// The receiver should persist any state data to using PHProjectChangeRequest, then call the completion handler.
+- (void)finishProjectWithCompletionHandler:(void (^)(void))completion;
+
+
+@end
+
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectInfo.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectInfo.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectInfo.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectInfo.h	2017-05-23 21:55:08.000000000 -0400
@@ -0,0 +1,296 @@
+//
+// PHProjectInfo.h
+// PhotosUI
+//
+// Copyright © 2017 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <PhotosUI/PhotosUITypes.h>
+
+@class PHCloudIdentifier;
+@class PHProjectSection;
+@class PHProjectSectionContent;
+@class PHProjectElement;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ PHProjectCreationSource is provided as a hint to project extensions of the user context at the time of project creation.
+ For example, if a user is viewing a Memory in the Photos app and from that chooses the 'Create Project' option, the
+ creationSource provided in PHProjectInfo will be PHProjectCreationSourceMemory.
+ */
+typedef NS_ENUM(NSInteger, PHProjectCreationSource) {
+    PHProjectCreationSourceUndefined = 0,
+    PHProjectCreationSourceUserSelection = 1,
+    PHProjectCreationSourceAlbum = 2,
+    PHProjectCreationSourceMemory = 3,
+    PHProjectCreationSourceMoment = 4,
+    PHProjectCreationSourceProject = 20,
+    PHProjectCreationSourceProjectBook = 21,
+    PHProjectCreationSourceProjectCalendar = 22,
+    PHProjectCreationSourceProjectCard = 23,
+    PHProjectCreationSourceProjectPrintOrder = 24,
+    PHProjectCreationSourceProjectSlideshow = 25,
+    PHProjectCreationSourceProjectExtension = 26,
+} NS_SWIFT_NAME(PHProjectInfo.CreationSource) NS_ENUM_AVAILABLE_MAC(10_13);
+
+
+/**
+ A PHProjectInfo object is created by Photos and passed along with a PHProjectExtensionContext any time Photos
+ creates a new project. It comprises the complete content description which a Photos Project Extension can
+ leverage to influence things like project layout, auto-flow, or theme selection. The properties in this class
+ are inmutable and the class cannot be instatiated by an extension directly.
+ */
+NS_CLASS_AVAILABLE_MAC(10_13)
+@interface PHProjectInfo : NSObject <NSSecureCoding>
+
+// Source from which the project was created.
+@property (nonatomic, readonly) PHProjectCreationSource creationSource;
+
+/**
+ Selected projectType value from the extensions options as defined in -[PHProjectExtensionController supportedProjectTypes].
+ See PHProjectExtensionController.h for more information on configuring the options.
+ */
+@property (nonatomic, readonly) PHProjectType projectType;
+
+// Array of project sections each containing one or more PHProjectSectionContent objects.
+@property (nonatomic, readonly) NSArray<PHProjectSection *> *sections;
+
+// PHProjectInfo cannot be directly instantiated.
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+@end
+
+
+/**
+ Options for the sectionType property in PHProjectSection which provides a hint to a section's intended usage.
+
+ - PHProjectSectionTypeUndefined: used when there is only one section and no suggested pagination or project construction
+ - PHProjectSectionTypeCover: represents the cover or title section of a project
+ - PHProjectSectionTypeContent: any section representing general content in a project
+ - PHProjectSectionTypeAuxiliary: auxiliary content (for example, cover flap in a book)
+ */
+typedef NS_ENUM(NSInteger, PHProjectSectionType) {
+    PHProjectSectionTypeUndefined = 0,
+    
+    PHProjectSectionTypeCover = 1,
+    PHProjectSectionTypeContent = 2,
+    PHProjectSectionTypeAuxiliary = 3,
+} NS_SWIFT_NAME(PHProjectSection.SectionType) NS_ENUM_AVAILABLE_MAC(10_13);
+
+
+/**
+ A PHProjectSection object represents a collection of content for the project including asset elements and text elements.
+ Each section contains one or more PHProjectSectionContent objects which provide suggested levels of "curation" for the
+ content contained in the section. The number of sections included in PHProjectInfo will vary depending on the
+ creation source at the time of the project initiation. For example:
+ - if user creates a project from a Memory, there will be one cover section with a key asset element and titling, plus one section containing multiple levels of curation that mirror the "Show Summary" and "Show More" options of the Memory
+ - if user creates a project from a single Album, the project info may only contain one section unless the album contains a large quantity of photos in which case, Photos may suggest section breaks based on Moments in the user's library
+ - if user creates a project from an existing Apple Book, Card, or Calendar, the sections provided in the project info will exactly match the pagination in that project (e.g., one section per page in a book).
+ */
+NS_CLASS_AVAILABLE_MAC(10_13)
+@interface PHProjectSection : NSObject <NSSecureCoding>
+
+/**
+ Array containing one or more PHProjectSectionContent objects. Ordered by number of elements from least to most.
+ Projects should only present one level of content to the user at a time as assets will be reused within
+ individual content objects.
+ */
+@property (nonatomic, readonly) NSArray<PHProjectSectionContent *> *sectionContents;
+
+// The intended usage of the section (e.g., cover, content, auxiliary)
+@property (nonatomic, readonly) PHProjectSectionType sectionType;
+
+// Title for the section (e.g., a Moment name or a general geographical location), might be an empty string.
+@property (nonatomic, readonly) NSString *title;
+
+// PHProjectSection cannot be directly instantiated.
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+@end
+
+
+/**
+ A PHProjectSectionContent object contains all the elements and suggested layout information for a specific
+ level of curation within a PHProjectSection. A section can provide multiple content objects, but
+ only one is intended to be used in a project based on the amount of content detail desired.
+ */
+NS_CLASS_AVAILABLE_MAC(10_13)
+@interface PHProjectSectionContent : NSObject <NSSecureCoding>
+
+// Array of asset, text, or journal entry elements contained in the content.
+@property (nonatomic, readonly) NSArray<__kindof PHProjectElement *> *elements;
+
+/**
+ The suggested layout of the content is provided in resolution-independent "grid space" units
+ where one grid space is the width of the defined project canvas divided by numberOfColumns.
+ If a project represents a "fixed layout" (e.g., it was created from an existing Apple Book, Card, or Calendar)
+ the specified numberOfColumns will always be 1.
+ */
+@property (nonatomic, readonly) NSInteger numberOfColumns;
+
+// Overall aspect ratio of the full content layout (width/height) to enable faithful replication in the project's layout.
+@property (nonatomic, readonly) double aspectRatio;
+
+// Convenience for getting a single array of all cloud asset identifiers referenced in the content without needing to enumerate elements.
+@property (nonatomic, readonly) NSArray<PHCloudIdentifier *> *cloudAssetIdentifiers;
+
+// PHProjectSectionContent cannot be directly instantiated.
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+@end
+
+
+/**
+ PHProjectElement is the superclass for all element objects. It is never directly used, but defines the shared
+ properties of any element in an instance of PHProjectSectionContent.
+ */
+NS_CLASS_AVAILABLE_MAC(10_13)
+@interface PHProjectElement : NSObject <NSSecureCoding>
+
+/**
+ Relative significance of any element in the section content is defined by it's weight.
+ Values range from 0.0 to 1.0 where the higher numbers represent higher overall significance.
+ Projects that allow a user to reduce the number of elements in any section content can use
+ this hint to determine which elements are most important to keep in order to preserve context.
+ Default is 0.5.
+ */
+@property (nonatomic, readonly) double weight;
+
+/**
+ Placement of elements in the suggested layout is provided in grid space coordinates. For example, a rect of (0,0,3,4)
+ represents a placement in the upper-left of the layout grid that is 3 grid units wide by 4 grid units high.
+ For layout grids with more than one column, the values in the rect will always be integral. For fixed layouts,
+ rect values will be in fractional unit values. If suggested placement could not be determined at time of project
+ creation, placement will contain CGRectNull.
+ */
+@property (nonatomic, readonly) CGRect placement;
+
+// PHProjectElement cannot be directly instantiated.
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+@end
+
+
+typedef NSString * PHProjectRegionOfInterestIdentifier NS_SWIFT_NAME(PHProjectRegionOfInterest.Identifier) NS_EXTENSIBLE_STRING_ENUM;
+
+/**
+ In PHProjectAssetElement objects, an array of PHProjectRegionOfInterest objects may be provided.
+ These regions represent specific areas in an asset that have signficant meaning. For example, faces
+ that are relevant to the user (as opposed to faces in a crowd) will be highlighted in the asset
+ to help with things like auto-pan, auto-zoom, or focusing on specific areas in the asset during animations or 
+ transitions. Regions representing the same person or object across multiple assets are cross-referenced through
+ the use of the identifier.
+ */
+NS_CLASS_AVAILABLE_MAC(10_13)
+@interface PHProjectRegionOfInterest : NSObject <NSSecureCoding>
+
+/*
+ Rect of the regionOfInterest in unit coordinates. For example: {(0.25, 0.25), (0.5, 0.5)}
+ The coordinate system is based on the dimensions of the asset's current version.
+ It does not take PHProjectAssetElement.cropRect into account.
+ */
+@property (nonatomic, readonly) CGRect rect;
+
+/**
+ Significance of the regionOfInterest in the overall project context is provided as a weight score.
+ For projects doing things like animation or transition between assets, focusing on the highest weighted
+ regions of interest will ensure that the presentation represents something that is most meaningful to the user.
+ Value range is a double between 0.0 and 1.0.
+ Default is 0.5.
+ */
+@property (nonatomic, readonly) double weight;
+
+/**
+ Identifier of the region of interest. Regions representing the same person or object will have
+ the same identifier across multiple assets.
+ */
+@property (nonatomic, readonly) PHProjectRegionOfInterestIdentifier identifier;
+
+// PHProjectRegionOfInterest cannot be directly instantiated.
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+@end
+
+
+/**
+ A PHProjectAssetElement object represents a media asset within a PHProjectSectionContent.
+ The underlying PHAsset can be accessed by converting the provided cloudAssetIdentifier to a localIdentifier,
+ then using the fetchAssetsWithLocalIdentifiers:options: class method defined in PHAsset.h.
+ */
+NS_CLASS_AVAILABLE_MAC(10_13)
+@interface PHProjectAssetElement : PHProjectElement <NSSecureCoding>
+
+/**
+ Cloud identifier for the underlying PHAsset. This identifier must be converted to a localIdentifier
+ before fetching, but if archiving the identifier in project data the provided PHCloudIdentifier should always be used.
+ */
+@property (nonatomic, readonly) PHCloudIdentifier *cloudAssetIdentifier;
+
+// If a user has explicitly annotated an asset (e.g., caption) that value will be provided in this property.
+@property (nonatomic, readonly) NSString *annotation;
+
+/**
+ If the asset was presented to the user in a cropped manner in Photos either automatically or
+ through user manipulation (pan & zoom) before the creation of the project, the visible image
+ area shown to the user will be provided as a crop rect. As a fallback, Photos may suggest a general
+ "safe crop" based on image content through this property. The rect is in unit coordinates with an upper left origin.
+ Default value: {(0.0, 0.0), (1.0,1.0)}
+ */
+@property (nonatomic, readonly) CGRect cropRect;
+
+/**
+ Array of regions of interest (faces, objects, etc.) in the assets.
+ Note: Photos will filter out features of an asset that it doesn't believe to be meaningful in the context
+ of the user's full library. For example, random faces in a crowd.
+ */
+@property (nonatomic, readonly) NSArray<PHProjectRegionOfInterest *> *regionsOfInterest;
+
+@end
+
+// Options for PHProjectTextElementType
+typedef NS_ENUM(NSInteger, PHProjectTextElementType) {
+    PHProjectTextElementTypeBody = 0,
+    PHProjectTextElementTypeTitle,
+    PHProjectTextElementTypeSubtitle,
+} NS_SWIFT_NAME(PHProjectTextElement.ElementType) NS_ENUM_AVAILABLE_MAC(10_13);
+
+/**
+ A PHProjectTextElement object represents formatted, positioned text that should be considered
+ for inclusion in a project. In this case of a Memory, this will always be the Title and Subtitle show in the
+ Memory header view. For projects created from Apple Book, Card, and Calendar projects, text appearing on any page. 
+ */
+NS_CLASS_AVAILABLE_MAC(10_13)
+@interface PHProjectTextElement : PHProjectElement <NSSecureCoding>
+
+// Unformatted, raw string for the text element
+@property (nonatomic, readonly) NSString *text;
+
+/**
+ If the text was presented to the user in a stylized manner in Photos,
+ attributedText will provide access to those same attributes.
+ */
+@property (nonatomic, readonly, nullable) NSAttributedString *attributedText;
+@property (readonly) PHProjectTextElementType textElementType;
+@end
+
+/**
+ A PHProjectJournalEntryElement object represents auxilary, date specific information that may be interesting
+ to include in a project. For example, callouts for specific birthdays or holidays. In general, these will only
+ be included for projects created from existing Apple Calendar projects.
+ */
+NS_CLASS_AVAILABLE_MAC(10_13)
+@interface PHProjectJournalEntryElement : PHProjectElement <NSSecureCoding>
+
+// date to which the provided asset and/or text pertain
+@property (nonatomic, readonly) NSDate *date;
+
+// representative asset, if any, for that date
+@property (nonatomic, readonly, nullable) PHProjectAssetElement *assetElement;
+
+// descriptive text (e.g., "Mom's Birthday") for that date
+@property (nonatomic, readonly, nullable) PHProjectTextElement *textElement;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectTypeDescription.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectTypeDescription.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectTypeDescription.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectTypeDescription.h	2017-05-23 21:55:08.000000000 -0400
@@ -0,0 +1,43 @@
+//
+//  PHProjectTypeDescription.h
+//  PhotosUI
+//
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#import <AppKit/AppKit.h>
+#import <PhotosUI/PhotosUITypes.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ A PHProjectTypeDescription object represents one project type choice in the project picker that is presented
+ to a user when creating a project via a project extension. An array of these objects is returned by the extenion in the
+ -[PHProjectExtensionController supportedProjectTypes] method. The info includes a type, localized title, description, image and optional subtype descriptions.
+ */
+@interface PHProjectTypeDescription : NSObject <NSSecureCoding>
+
+// Identifier for the project type info. These should be added to the extensible string enum defined in PhotosUITypes.h.
+@property (nonatomic, copy, readonly) PHProjectType projectType;
+
+// Localized title and description of the project type to be displayed to the user. The title is required, but description is optional.
+@property (nonatomic, copy, readonly) NSString *localizedTitle;
+@property (nonatomic, copy, readonly, nullable) NSString *localizedDescription;
+
+// Optional image to be associated with the project type in the picker; PNG images are recommended.
+@property (nonatomic, copy, readonly, nullable) NSImage *image;
+
+// Array of type descriptions for subtype descriptions, may be empty.
+@property (nonatomic, copy, readonly) NSArray<PHProjectTypeDescription *> *subtypeDescriptions;
+
+// Designated initializer.
+- (instancetype)initWithProjectType:(PHProjectType)projectType title:(NSString *)localizedTitle description:(nullable NSString *)localizedDescription image:(nullable NSImage *)image subtypeDescriptions:(NSArray<PHProjectTypeDescription *> *)subtypeDescriptions NS_DESIGNATED_INITIALIZER;
+
+// Convenience initializer without subtype descriptions.
+- (instancetype)initWithProjectType:(PHProjectType)projectType title:(NSString *)localizedTitle description:(nullable NSString *)localizedDescription image:(nullable NSImage *)image;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PhotosUI.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PhotosUI.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PhotosUI.h	2016-10-10 21:19:27.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PhotosUI.h	2017-05-23 21:55:08.000000000 -0400
@@ -2,7 +2,7 @@
 //  PhotosUI.h
 //  PhotosUI
 //
-//  Copyright (c) 2015 Apple Inc. All rights reserved.
+//  Copyright (c) 2017 Apple Inc. All rights reserved.
 //
 
 #ifndef PhotosUI_PhotosUI_h
@@ -10,5 +10,8 @@
 
 #import <PhotosUI/PHContentEditingController.h>
 #import <PhotosUI/PHLivePhotoView.h>
-
+#import <PhotosUI/PHProjectExtensionContext.h>
+#import <PhotosUI/PHProjectExtensionController.h>
+#import <PhotosUI/PHProjectInfo.h>
+#import <PhotosUI/PHProjectTypeDescription.h>
 #endif
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PhotosUITypes.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PhotosUITypes.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PhotosUITypes.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PhotosUITypes.h	2017-05-23 21:55:08.000000000 -0400
@@ -0,0 +1,13 @@
+//
+//  PhotosUITypes.h
+//  PhotosUI
+//
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+
+/**
+ Extensible enumerator for PHProjectType. See PHProjectExtensionController.h for more information.
+ */
+typedef NSString * PHProjectType NS_EXTENSIBLE_STRING_ENUM;
+extern PHProjectType const PHProjectTypeUndefined	API_AVAILABLE(macos(10.13));

```