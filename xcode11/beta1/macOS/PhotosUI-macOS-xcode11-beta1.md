#PhotosUI.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHContentEditingController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHContentEditingController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHContentEditingController.h	2018-09-24 21:16:02.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHContentEditingController.h	2019-06-01 16:49:32.000000000 -0400
@@ -7,7 +7,10 @@
 
 #import <Foundation/Foundation.h>
 
+@class NSImage;
+
 NS_ASSUME_NONNULL_BEGIN
+API_AVAILABLE_BEGIN(macos(10.11), ios(8)) API_UNAVAILABLE_BEGIN(uikitformac)
 
 @class PHAdjustmentData, PHContentEditingInput, PHContentEditingOutput;
 
@@ -32,4 +35,5 @@
 
 @end
 
+API_AVAILABLE_END API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHEditingExtensionContext.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHEditingExtensionContext.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHEditingExtensionContext.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHEditingExtensionContext.h	2019-06-01 16:49:32.000000000 -0400
@@ -0,0 +1,13 @@
+//
+//  PHEditingExtensionContext.h
+//  PhotosUI
+//
+//  Copyright (c) 2014 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+OS_EXPORT API_UNAVAILABLE(macos) API_UNAVAILABLE(uikitformac)
+@interface PHEditingExtensionContext : NSExtensionContext
+
+@end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHLivePhotoView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHLivePhotoView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHLivePhotoView.h	2018-09-24 21:16:02.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHLivePhotoView.h	2019-05-30 00:31:30.000000000 -0400
@@ -5,27 +5,32 @@
 //  Copyright © 2015 Apple Inc. All rights reserved.
 //
 
+#import <TargetConditionals.h>
+
 #import <AppKit/AppKit.h>
 #import <Photos/PHLivePhoto.h>
 
 NS_ASSUME_NONNULL_BEGIN
+API_AVAILABLE_BEGIN(macos(10.12))
 
 @protocol PHLivePhotoViewDelegate;
 
+
 typedef NS_ENUM(NSInteger, PHLivePhotoViewPlaybackStyle) {
     PHLivePhotoViewPlaybackStyleUndefined = 0,
     PHLivePhotoViewPlaybackStyleFull,
     PHLivePhotoViewPlaybackStyleHint,
-} NS_ENUM_AVAILABLE_MAC(10_12);
+};
 
 typedef NS_ENUM(NSInteger, PHLivePhotoViewContentMode) {
-	PHLivePhotoViewContentModeAspectFit,
-	PHLivePhotoViewContentModeAspectFill,
-} NS_ENUM_AVAILABLE_MAC(10_12);
+    PHLivePhotoViewContentModeAspectFit,
+    PHLivePhotoViewContentModeAspectFill,
+};
 
-NS_CLASS_AVAILABLE_MAC(10_12)
+OS_EXPORT
 @interface PHLivePhotoView : NSView
 
+
 @property (readwrite, nonatomic, weak, nullable) id<PHLivePhotoViewDelegate> delegate;
 
 /// Live photo displayed in the receiver.
@@ -40,19 +45,20 @@
 /// Indicates whether the audio of the Live Photo is muted.
 @property (readwrite, nonatomic, assign, getter=isMuted) BOOL muted;
 
+
 /// The following methods allow the client to manually trigger playback. If the live photo is changed during playback, it will be immediately interrupted.
 - (void)startPlaybackWithStyle:(PHLivePhotoViewPlaybackStyle)playbackStyle;
 - (void)stopPlayback;
+
 /// Stops live photo playback. If animated is NO, the photo is immediately displayed.
 - (void)stopPlaybackAnimated:(BOOL)animated;
 
 /// Directly access the livePhotoBadge in cases where it should be added to a different place in the view hierachy and not the live photo view. This can be useful when the live photo view is added to a scroll view.
-@property (readonly, nonatomic, strong, nullable) NSView *livePhotoBadgeView NS_AVAILABLE_MAC(10_12);
-
+@property (readonly, nonatomic, strong, nullable) NSView *livePhotoBadgeView;
 @end
 
 
-NS_CLASS_AVAILABLE_MAC(10_12)
+OS_EXPORT
 @protocol PHLivePhotoViewDelegate <NSObject>
 @optional
 
@@ -62,5 +68,5 @@
 
 @end
 
-
+API_AVAILABLE_END
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectExtensionContext.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectExtensionContext.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectExtensionContext.h	2018-09-24 21:16:02.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectExtensionContext.h	2019-05-30 00:31:30.000000000 -0400
@@ -14,12 +14,13 @@
 @class PHProjectInfo;
 
 NS_ASSUME_NONNULL_BEGIN
+API_AVAILABLE_BEGIN(macos(10.13))
 
 /**
  When a Photos project extension is initialized, it is handed a PHProjectExtensionContext object.
  This object provides the extension access to the underlying project as well as the photo library from which assets can be fetched.
  */
-NS_CLASS_AVAILABLE_MAC(10_13)
+OS_EXPORT
 @interface PHProjectExtensionContext : NSExtensionContext
 
 @property (nonatomic, readonly) PHPhotoLibrary *photoLibrary;
@@ -49,4 +50,5 @@
 
 @end
 
+API_AVAILABLE_END
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectExtensionController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectExtensionController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectExtensionController.h	2018-09-24 21:16:02.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectExtensionController.h	2019-05-30 00:31:30.000000000 -0400
@@ -11,8 +11,8 @@
 @class PHProjectExtensionContext;
 
 NS_ASSUME_NONNULL_BEGIN
+API_AVAILABLE_BEGIN(macos(10.13))
 
-NS_CLASS_AVAILABLE_MAC(10_13)
 /**
  The principal view controller for any Photos Project Extension must conform to the PHProjectExtensionController protocol.
  Methods in this protocol define the basic lifecycle of the extension controller as well as optionally allow for
@@ -63,4 +63,5 @@
 
 @end
 
+API_AVAILABLE_END
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectInfo.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectInfo.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectInfo.h	2018-09-24 21:16:02.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectInfo.h	2019-05-30 00:31:30.000000000 -0400
@@ -15,6 +15,7 @@
 @class PHProjectElement;
 
 NS_ASSUME_NONNULL_BEGIN
+API_AVAILABLE_BEGIN(macos(10.13))
 
 /**
  PHProjectCreationSource is provided as a hint to project extensions of the user context at the time of project creation.
@@ -43,7 +44,7 @@
  leverage to influence things like project layout, auto-flow, or theme selection. The properties in this class
  are inmutable and the class cannot be instatiated by an extension directly.
  */
-NS_CLASS_AVAILABLE_MAC(10_13)
+OS_EXPORT
 @interface PHProjectInfo : NSObject <NSSecureCoding>
 
 /// Source from which the project was created.
@@ -103,7 +104,7 @@
  - if user creates a project from a single Album, the project info may only contain one section unless the album contains a large quantity of photos in which case, Photos may suggest section breaks based on Moments in the user's library
  - if user creates a project from an existing Apple Book, Card, or Calendar, the sections provided in the project info will exactly match the pagination in that project (e.g., one section per page in a book).
  */
-NS_CLASS_AVAILABLE_MAC(10_13)
+OS_EXPORT
 @interface PHProjectSection : NSObject <NSSecureCoding>
 
 /**
@@ -130,7 +131,7 @@
  level of curation within a PHProjectSection. A section can provide multiple content objects, but
  only one is intended to be used in a project based on the amount of content detail desired.
  */
-NS_CLASS_AVAILABLE_MAC(10_13)
+OS_EXPORT
 @interface PHProjectSectionContent : NSObject <NSSecureCoding>
 
 /// Array of asset, text, or journal entry elements contained in the content.
@@ -166,7 +167,7 @@
  PHProjectElement is the superclass for all element objects. It is never directly used, but defines the shared
  properties of any element in an instance of PHProjectSectionContent.
  */
-NS_CLASS_AVAILABLE_MAC(10_13)
+OS_EXPORT
 @interface PHProjectElement : NSObject <NSSecureCoding>
 
 /**
@@ -203,7 +204,7 @@
  transitions. Regions representing the same person or object across multiple assets are cross-referenced through
  the use of the identifier.
  */
-NS_CLASS_AVAILABLE_MAC(10_13)
+OS_EXPORT
 @interface PHProjectRegionOfInterest : NSObject <NSSecureCoding>
 
 /*
@@ -249,7 +250,7 @@
  The underlying PHAsset can be accessed by converting the provided cloudAssetIdentifier to a localIdentifier,
  then using the fetchAssetsWithLocalIdentifiers:options: class method defined in PHAsset.h.
  */
-NS_CLASS_AVAILABLE_MAC(10_13)
+OS_EXPORT
 @interface PHProjectAssetElement : PHProjectElement <NSSecureCoding>
 
 /**
@@ -298,7 +299,7 @@
  for inclusion in a project. In this case of a Memory, this will always be the Title and Subtitle show in the
  Memory header view. For projects created from Apple Book, Card, and Calendar projects, text appearing on any page. 
  */
-NS_CLASS_AVAILABLE_MAC(10_13)
+OS_EXPORT
 @interface PHProjectTextElement : PHProjectElement <NSSecureCoding>
 
 /// Unformatted, raw string for the text element
@@ -317,7 +318,7 @@
  to include in a project. For example, callouts for specific birthdays or holidays. In general, these will only
  be included for projects created from existing Apple Calendar projects.
  */
-NS_CLASS_AVAILABLE_MAC(10_13)
+OS_EXPORT
 @interface PHProjectJournalEntryElement : PHProjectElement <NSSecureCoding>
 
 /// Date to which the provided asset and/or text pertain
@@ -330,11 +331,14 @@
 @property (nonatomic, readonly, nullable) PHProjectTextElement *textElement;
 @end
 
+API_AVAILABLE_END
+API_AVAILABLE_BEGIN(macos(10.14))
+
 /**
  A PHProjectMapElement object representing a map with annotations.
  In general, these will only be included for projects created from existing Apple Print Product projects.
  */
-API_AVAILABLE(macos(10.14))
+OS_EXPORT
 @interface PHProjectMapElement : PHProjectElement <NSSecureCoding>
 /// The type of the map in the project.
 @property (nonatomic, readonly) MKMapType mapType;
@@ -347,4 +351,5 @@
 @property (nonatomic, copy, readonly) NSArray<id<MKAnnotation>> *annotations;
 @end
 
+API_AVAILABLE_END
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectTypeDescription.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectTypeDescription.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectTypeDescription.h	2018-09-24 21:16:02.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectTypeDescription.h	2019-05-30 00:31:30.000000000 -0400
@@ -9,6 +9,7 @@
 #import <PhotosUI/PhotosUITypes.h>
 
 NS_ASSUME_NONNULL_BEGIN
+API_AVAILABLE_BEGIN(macos(10.13))
 
 /**
  A PHProjectTypeDescription object represents one project type choice in the project picker that is presented
@@ -17,7 +18,6 @@
  -[PHProjectExtensionController typeDescriptionDataSourceForCategory:invalidator:].
  The info includes a type, localized title, localized (attributed) description, image and optional subtype descriptions.
  */
-API_AVAILABLE(macos(10.13))
 @interface PHProjectTypeDescription : NSObject <NSSecureCoding>
 
 /// Identifier for the project type info. These should be added to the extensible string enum defined in PhotosUITypes.h.
@@ -80,4 +80,5 @@
 
 @end
 
+API_AVAILABLE_END
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectTypeDescriptionDataSource.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectTypeDescriptionDataSource.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectTypeDescriptionDataSource.h	2018-09-24 21:16:02.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectTypeDescriptionDataSource.h	2019-05-30 00:31:30.000000000 -0400
@@ -8,7 +8,8 @@
 #import <PhotosUI/PHProjectTypeDescription.h>
 
 NS_ASSUME_NONNULL_BEGIN
-API_AVAILABLE(macos(10.14))
+API_AVAILABLE_BEGIN(macos(10.14))
+
 @protocol PHProjectTypeDescriptionDataSource <NSObject>
 @required
 /**
@@ -45,7 +46,7 @@
 
 @end
 
-API_AVAILABLE(macos(10.14))
+
 @protocol PHProjectTypeDescriptionInvalidator <NSObject>
 @required
 
@@ -65,4 +66,5 @@
 - (void)invalidateFooterTextForSubtypesOfProjectType:(PHProjectType)projectType;
 @end
 
+API_AVAILABLE_END
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PhotosUI.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PhotosUI.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PhotosUI.h	2018-09-24 21:16:02.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PhotosUI.h	2019-05-30 00:31:30.000000000 -0400
@@ -2,16 +2,23 @@
 //  PhotosUI.h
 //  PhotosUI
 //
-//  Copyright (c) 2017 Apple Inc. All rights reserved.
+//  Copyright (c) 2014 Apple Inc. All rights reserved.
 //
 
 #ifndef PhotosUI_PhotosUI_h
 #define PhotosUI_PhotosUI_h
 
-#import <PhotosUI/PHContentEditingController.h>
+#import <TargetConditionals.h>
+
 #import <PhotosUI/PHLivePhotoView.h>
+
+#import <PhotosUI/PHContentEditingController.h>
+#import <PhotosUI/PHEditingExtensionContext.h>
+
+#import <PhotosUI/PhotosUITypes.h>
 #import <PhotosUI/PHProjectExtensionContext.h>
 #import <PhotosUI/PHProjectExtensionController.h>
 #import <PhotosUI/PHProjectInfo.h>
 #import <PhotosUI/PHProjectTypeDescription.h>
+
 #endif

```