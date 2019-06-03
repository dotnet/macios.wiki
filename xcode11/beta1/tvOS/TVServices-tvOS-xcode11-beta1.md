# TVServices.framework
## Sebastien

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVAppProfileDescriptor.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVAppProfileDescriptor.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVAppProfileDescriptor.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVAppProfileDescriptor.h	2019-06-02 01:38:11.000000000 -0400
@@ -0,0 +1,36 @@
+//
+//  TVAppProfileDescriptor.h
+//  TVServices Framework
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <TVServices/TVServicesDefines.h>
+
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @class         TVAppProfileDescriptor
+ @abstract      A simple model object that describes a profile within an app that has multiple user profiles.
+ */
+API_AVAILABLE(tvos(13.0))
+@interface TVAppProfileDescriptor : NSObject <NSCopying, NSSecureCoding>
+
+/*!
+ @method        initWithName:
+ @abstract      Initializes a new descriptor with a name.
+ */
+- (instancetype)initWithName:(NSString *)name;
+
+/*!
+ @property      name
+ @abstract      The user visible label of the profile.
+ */
+@property (nonatomic, copy) NSString *name;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentIdentifier.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentIdentifier.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentIdentifier.h	2018-10-16 01:39:19.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentIdentifier.h	2019-06-02 01:38:10.000000000 -0400
@@ -29,7 +29,7 @@
                 be confused by equal identifier strings in content identifiers with
                 different container hierarchies.
  */
-NS_CLASS_AVAILABLE_IOS(9_0)
+API_DEPRECATED("TVContentIdentifier has been replaced by TVTopShelfContentProvider", tvos(9.0, 13.0))
 @interface TVContentIdentifier : NSObject <NSCopying, NSSecureCoding>
 
 /*!
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentItem.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentItem.h	2018-10-16 01:39:46.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentItem.h	2019-06-02 01:39:56.000000000 -0400
@@ -24,7 +24,7 @@
                 will not apply to all individual items or groups or types
                 of content.
  */
-NS_CLASS_AVAILABLE_IOS(9_0)
+API_DEPRECATED("TVContentItem has been replaced by TVTopShelfItem", tvos(9.0, 13.0))
 @interface TVContentItem : NSObject <NSCopying, NSSecureCoding>
 
 /*!
@@ -42,7 +42,7 @@
                 property will be used as a last resort, for backwards
                 compatibility with older tvOS.
  */
-@property (nonatomic, copy, nullable) NSURL *imageURL NS_DEPRECATED_IOS(9_0, 11_0, "Use setImageURL:forTraits: to set image URLs into TVContentItem.");
+@property (nonatomic, copy, nullable) NSURL *imageURL API_DEPRECATED("Use setImageURL:forTraits: to set image URLs into TVContentItem.", tvos(9.0, 11.0));
 
 /*!
  @enum          TVContentItemImageTrait
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVServices.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVServices.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVServices.h	2018-10-16 01:39:19.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVServices.h	2019-06-02 01:38:10.000000000 -0400
@@ -12,3 +12,18 @@
 #import <TVServices/TVContentItem.h>
 #import <TVServices/TVTopShelfProvider.h>
 
+#import <TVServices/TVAppProfileDescriptor.h>
+#import <TVServices/TVUserManager.h>
+
+#import <TVServices/TVTopShelfAction.h>
+#import <TVServices/TVTopShelfCarouselContent.h>
+#import <TVServices/TVTopShelfCarouselItem.h>
+#import <TVServices/TVTopShelfContent.h>
+#import <TVServices/TVTopShelfContentProvider.h>
+#import <TVServices/TVTopShelfInsetContent.h>
+#import <TVServices/TVTopShelfItem.h>
+#import <TVServices/TVTopShelfItemCollection.h>
+#import <TVServices/TVTopShelfNamedAttribute.h>
+#import <TVServices/TVTopShelfObject.h>
+#import <TVServices/TVTopShelfSectionedItem.h>
+#import <TVServices/TVTopShelfSectionedContent.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfAction.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfAction.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfAction.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfAction.h	2019-06-02 01:38:10.000000000 -0400
@@ -0,0 +1,29 @@
+//
+//  TVTopShelfAction.h
+//  TVServices
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <TVServices/TVServicesDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/// An object that describes a user action in the Top Shelf.
+API_AVAILABLE(tvos(13.0))
+@interface TVTopShelfAction : NSObject
+
+/// The URL that will be opened when the action is selected.
+@property (nonatomic, copy, readonly) NSURL *URL;
+
+/// Create an action.
+- (instancetype)initWithURL:(NSURL *)URL NS_DESIGNATED_INITIALIZER;
+
+- (instancetype)init NS_UNAVAILABLE;
+
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfCarouselContent.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfCarouselContent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfCarouselContent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfCarouselContent.h	2019-06-02 01:38:10.000000000 -0400
@@ -0,0 +1,44 @@
+//
+//  TVTopShelfCarouselContent.h
+//  TVServices
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <TVServices/TVTopShelfContent.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class TVTopShelfCarouselItem;
+
+/// The style of the carousel content.
+typedef NS_ENUM(NSInteger, TVTopShelfCarouselContentStyle)
+{
+    /// Carousel content that shows action buttons.
+    TVTopShelfCarouselContentStyleActions,
+
+    /// Carousel content that shows action buttons and details about the item.
+    TVTopShelfCarouselContentStyleDetails
+} NS_SWIFT_NAME(TVTopShelfCarouselContent.Style) API_AVAILABLE(tvos(13.0));
+
+/// An object that represents carousel content.
+API_AVAILABLE(tvos(13.0))
+@interface TVTopShelfCarouselContent : NSObject <TVTopShelfContent>
+
+/// The content's style.
+@property (nonatomic, readonly) TVTopShelfCarouselContentStyle style;
+
+/// The content's items.
+@property (nonatomic, readonly, copy) NSArray<TVTopShelfCarouselItem *> *items;
+
+/// Create a content with the given style and items.
+- (instancetype)initWithStyle:(TVTopShelfCarouselContentStyle)style items:(NSArray<TVTopShelfCarouselItem *> *)items NS_DESIGNATED_INITIALIZER;
+
+- (instancetype)init NS_UNAVAILABLE;
+
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfCarouselItem.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfCarouselItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfCarouselItem.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfCarouselItem.h	2019-06-02 01:38:10.000000000 -0400
@@ -0,0 +1,87 @@
+//
+//  TVTopShelfCarouselItem.h
+//  TVServices
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <TVServices/TVTopShelfItem.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/// Options for describing media capabilities supported by a movie or show.
+typedef NS_OPTIONS(NSUInteger, TVTopShelfCarouselItemMediaOptions)
+{
+    /// High-definition video resolution.
+    ///
+    /// Only one resolution value should be provided.
+    TVTopShelfCarouselItemVideoResolutionHD = 1 << 0,
+
+    /// Ultra-high-definition 4K video resolution.
+    ///
+    /// Only one resolution value should be provided.
+    TVTopShelfCarouselItemVideoResolution4K = 2 << 0,
+
+    /// High-dynamic-range video.
+    ///
+    /// Only one color space value should be provided.
+    TVTopShelfCarouselItemVideoColorSpaceHDR = 1 << 6,
+
+    /// Dolby Vision video.
+    ///
+    /// Only one color space value should be provided.
+    TVTopShelfCarouselItemVideoColorSpaceDolbyVision = 2 << 6,
+
+    /// Whether the movie or show supports Dolby Atmos audio.
+    TVTopShelfCarouselItemAudioDolbyAtmos = 1 << 12,
+
+    /// Whether the movie or show supports closed captioning.
+    TVTopShelfCarouselItemAudioTranscriptionClosedCaptioning = 1 << 13,
+
+    /// Whether the movie or show supports subtitles for the deaf and hard-of-hearing.
+    TVTopShelfCarouselItemAudioTranscriptionSDH = 1 << 14,
+
+    /// Whether the movie or show supports audio descriptions.
+    TVTopShelfCarouselItemAudioDescription = 1 << 15
+} API_AVAILABLE(tvos(13.0)) NS_SWIFT_NAME(TVTopShelfCarouselItem.MediaOptions);
+
+/// An object that represents a single item in the carousel content style.
+API_AVAILABLE(tvos(13.0))
+@interface TVTopShelfCarouselItem : TVTopShelfItem
+
+/// A localized string that describes why this item is being shown in the Top Shelf.
+@property (nonatomic, copy, nullable) NSString *contextTitle;
+
+/// A descriptive summary of the movie or show.
+@property (nonatomic, copy, nullable) NSString *summary;
+
+/// The genre of the movie or show.
+@property (nonatomic, copy, nullable) NSString *genre;
+
+/// The length of the movie or show.
+@property (nonatomic) NSTimeInterval duration;
+
+/// The date this item was created or released.
+@property (nonatomic, copy, nullable) NSDate *creationDate;
+
+/// The media options supported by the movie or show.
+///
+/// Values provided here are used to show media capability badges in the Top Shelf UI.
+@property (nonatomic) TVTopShelfCarouselItemMediaOptions mediaOptions;
+
+/// The trailer for the movie or show.
+///
+/// If provided this video is played after the image or cinemagraph when the user rests on the item.
+@property (nonatomic, copy, nullable) NSURL *previewVideoURL;
+
+/// A looping video shown before the preview video instead of the image.
+///
+/// If provided this video takes the place of the image. It will loop without sound until the preview video is ready to play.
+@property (nonatomic, copy, nullable) NSURL *cinemagraphURL;
+
+/// A collection of up to 4 named attributes displayed by the Top Shelf UI in a stylized manner.
+@property (nonatomic, copy) NSArray<TVTopShelfNamedAttribute *> *namedAttributes;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfContent.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfContent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfContent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfContent.h	2019-06-02 01:38:10.000000000 -0400
@@ -0,0 +1,17 @@
+//
+//  TVTopShelfContent.h
+//  TVServices
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(tvos(13.0))
+@protocol TVTopShelfContent <NSObject>
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfContentProvider.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfContentProvider.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfContentProvider.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfContentProvider.h	2019-06-02 01:38:10.000000000 -0400
@@ -0,0 +1,30 @@
+//
+//  TVTopShelfContentProvider.h
+//  TVServices
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@protocol TVTopShelfContent;
+
+// The principal class of an extension should subclass this object to provide Top Shelf content.
+API_AVAILABLE(tvos(13.0))
+@interface TVTopShelfContentProvider : NSObject
+
+/// Load Top Shelf content.
+///
+/// If the completion handler is not called in a timely manner or is called with empty content the system will display the static image instead.
+///
+/// - parameter completionHandler: You must call this handler and should do so as soon as possible. The handler can be called on any queue.
+- (void)loadTopShelfContentWithCompletionHandler:(void (^) (id<TVTopShelfContent> _Nullable content))completionHandler;
+
+/// Can be called from an application or extension to tell the system that your Top Shelf content has changed.
++ (void)topShelfContentDidChange;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfInsetContent.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfInsetContent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfInsetContent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfInsetContent.h	2019-06-02 01:38:10.000000000 -0400
@@ -0,0 +1,35 @@
+//
+//  TVTopShelfInsetContent.h
+//  TVServices
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <CoreGraphics/CoreGraphics.h>
+#import <TVServices/TVTopShelfContent.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class TVTopShelfItem;
+
+/// An object that represents inset banner content.
+API_AVAILABLE(tvos(13.0))
+@interface TVTopShelfInsetContent : NSObject <TVTopShelfContent>
+
+/// The content's items.
+@property (nonatomic, readonly, copy) NSArray<TVTopShelfItem *> *items;
+
+/// The size of images in the inset content style.
+@property (nonatomic, readonly, class) CGSize imageSize;
+
+/// Create a content with the given items.
+- (instancetype)initWithItems:(NSArray<TVTopShelfItem *> *)items;
+
+- (instancetype)init NS_UNAVAILABLE;
+
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfItem.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfItem.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfItem.h	2019-06-02 01:38:10.000000000 -0400
@@ -0,0 +1,68 @@
+//
+//  TVTopShelfItem.h
+//  TVServices
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <TVServices/TVTopShelfObject.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class TVTopShelfAction;
+@class TVTopShelfNamedAttribute;
+
+/// A set of traits that allows the system to request variants of an image.
+typedef NS_OPTIONS(NSUInteger, TVTopShelfItemImageTraits)
+{
+    /// Variant used when the device is running in 1x.
+    ///
+    /// This trait implies the sRGB color space.
+    TVTopShelfItemImageTraitScreenScale1x = 1 << 0,
+
+    /// Variant used when the device is running in 2x.
+    ///
+    /// This trait implies the P3 color space.
+    TVTopShelfItemImageTraitScreenScale2x = 2 << 0
+} API_AVAILABLE(tvos(13.0)) NS_SWIFT_NAME(TVTopShelfItem.ImageTraits);
+
+/// The base class for describing Top Shelf content to the system.
+API_AVAILABLE(tvos(13.0))
+@interface TVTopShelfItem : TVTopShelfObject
+
+/// The item's unique identifier.
+///
+/// This identifier must be unique in the set of items you return to the system.
+@property (nonatomic, readonly, copy) NSString *identifier;
+
+/// The action performed when the user wants to play an item.
+///
+/// In sectioned and inset content styles this action is used when the user presses the play/pause button when the item is focused. In carousel content styles this is the first button shown to the user.
+@property (nonatomic, strong, nullable) TVTopShelfAction *playAction;
+
+/// The action performed when the user wants to see more information about an item.
+///
+/// In sectioned and inset content styles this action is used when the user selects the item. In carousel content styles this is the second button shown to the user.
+@property (nonatomic, strong, nullable) TVTopShelfAction *displayAction;
+
+/// The date when the user will no longer be able to access the item.
+@property (nonatomic, copy, nullable) NSDate *expirationDate;
+
+/// Set an image URL for the given combination of traits.
+///
+/// In sectioned and inset content styles this is the image displayed for the item. In carousel content styles this image is displayed before the preview video.
+- (void)setImageURL:(nullable NSURL *)imageURL forTraits:(TVTopShelfItemImageTraits)traits;
+
+/// Get the image URL for the given combination of traits.
+///
+/// In sectioned and inset content styles this is the image displayed for the item. In carousel content styles this image is displayed before the preview video.
+- (nullable NSURL *)imageURLForTraits:(TVTopShelfItemImageTraits)traits;
+
+/// Create an item with a unique identifier.
+///
+/// This identifier must be unique in the set of items you return to the system.
+- (instancetype)initWithIdentifier:(NSString *)identifier NS_DESIGNATED_INITIALIZER;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfItemCollection.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfItemCollection.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfItemCollection.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfItemCollection.h	2019-06-02 01:38:10.000000000 -0400
@@ -0,0 +1,26 @@
+//
+//  TVTopShelfItemCollection.h
+//  TVServices
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <TVServices/TVTopShelfObject.h>
+
+@class TVTopShelfItem;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/// An object that represents a collection of Top Shelf items that can be displayed in a section.
+API_AVAILABLE(tvos(13.0))
+@interface TVTopShelfItemCollection<Item : TVTopShelfItem *> : TVTopShelfObject
+
+/// The collection's items.
+@property (nonatomic, readonly, copy) NSArray<Item> *items;
+
+/// Create a collection of items.
+- (instancetype)initWithItems:(NSArray<Item> *)items;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfNamedAttribute.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfNamedAttribute.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfNamedAttribute.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfNamedAttribute.h	2019-06-02 01:38:10.000000000 -0400
@@ -0,0 +1,31 @@
+//
+//  TVTopShelfNamedAttribute.h
+//  TVServices
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/// An object that represents a named attribute with a list of associated values. Instances of this class will be displayed in a stylized manner by the Top Shelf UI.
+API_AVAILABLE(tvos(13.0))
+@interface TVTopShelfNamedAttribute : NSObject
+
+/// The attribute's localized name.
+@property (nonatomic, readonly, copy) NSString *name;
+
+/// The attribute's values.
+@property (nonatomic, readonly, copy) NSArray<NSString *> *values;
+
+/// Create a named attribute.
+- (instancetype)initWithName:(NSString *)name values:(NSArray<NSString *> *)values NS_DESIGNATED_INITIALIZER;
+
+- (instancetype)init NS_UNAVAILABLE;
+
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfObject.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfObject.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfObject.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfObject.h	2019-06-02 01:38:10.000000000 -0400
@@ -0,0 +1,25 @@
+//
+//  TVTopShelfObject.h
+//  TVServices
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/// An abstract base class for describing Top Shelf items and Top Shelf item collections.
+API_AVAILABLE(tvos(13.0))
+@interface TVTopShelfObject : NSObject
+
+/// The title of the section or item.
+@property (nonatomic, copy, nullable) NSString *title;
+
+- (instancetype)init NS_UNAVAILABLE;
+
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfProvider.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfProvider.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfProvider.h	2018-10-16 01:39:19.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfProvider.h	2019-06-02 01:38:10.000000000 -0400
@@ -16,7 +16,7 @@
 typedef NS_ENUM(NSInteger, TVTopShelfContentStyle) {
     TVTopShelfContentStyleInset = 1,
     TVTopShelfContentStyleSectioned = 2
-} NS_AVAILABLE_IOS(9_0);
+} API_DEPRECATED("TVTopShelfProvider has been replaced by TVTopShelfContent", tvos(9.0, 13.0));
 
 /*!
  @protocol      TVTopShelfProvider
@@ -31,6 +31,7 @@
                 for the display of the content items are given by the
                 TVTopShelfContentStyle enumeration.
  */
+API_DEPRECATED("TVTopShelfProvider has been replaced by TVTopShelfContentProvider", tvos(9.0, 13.0))
 @protocol TVTopShelfProvider
 
 /*!
@@ -63,6 +64,7 @@
                 the data from the extension, at some point in the future (not
                 necessarily right away).
  */
+API_DEPRECATED("TVTopShelfItemsDidChangeNotification has been replaced by [TVTopShelfContentProvider topShelfContentDidChange]", tvos(9.0, 13.0))
 TV_EXTERN NSString *const TVTopShelfItemsDidChangeNotification NS_AVAILABLE_IOS(9_0);
 
 /*!
@@ -72,6 +74,7 @@
                 current running version of the OS.
  @discussion    For shapes not supported in the given style, returns CGSizeZero.
  */
+API_DEPRECATED("TVTopShelfImageSizeForShape has been replaced by [TVTopShelfSectionedContent imageSizeForImageShape:] and [TVTopShelfInsetContent imageSize]", tvos(9.0, 13.0))
 TV_EXTERN CGSize TVTopShelfImageSizeForShape(TVContentItemImageShape shape, TVTopShelfContentStyle style) NS_AVAILABLE_IOS(9_0);
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfSectionedContent.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfSectionedContent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfSectionedContent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfSectionedContent.h	2019-06-02 01:38:10.000000000 -0400
@@ -0,0 +1,35 @@
+//
+//  TVTopShelfSectionedContent.h
+//  TVServices
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <CoreGraphics/CoreGraphics.h>
+#import <TVServices/TVTopShelfContent.h>
+#import <TVServices/TVTopShelfItemCollection.h>
+#import <TVServices/TVTopShelfSectionedItem.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/// An object that represents sectioned content.
+API_AVAILABLE(tvos(13.0))
+@interface TVTopShelfSectionedContent : NSObject <TVTopShelfContent>
+
+/// The content's sections.
+@property (nonatomic, readonly, copy) NSArray<TVTopShelfItemCollection<TVTopShelfSectionedItem *> *> *sections;
+
+/// Create a content with the given sections.
+- (instancetype)initWithSections:(NSArray<TVTopShelfItemCollection<TVTopShelfSectionedItem *> *> *)sections NS_DESIGNATED_INITIALIZER;
+
+/// Get image size for the given shape.
++ (CGSize)imageSizeForImageShape:(TVTopShelfSectionedItemImageShape)shape;
+
+- (instancetype)init NS_UNAVAILABLE;
+
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfSectionedItem.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfSectionedItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfSectionedItem.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfSectionedItem.h	2019-06-02 01:38:10.000000000 -0400
@@ -0,0 +1,41 @@
+//
+//  TVTopShelfSectionedItem.h
+//  TVServices
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <TVServices/TVTopShelfItem.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/// The shape of an image in the sectioned content style.
+typedef NS_ENUM(NSInteger, TVTopShelfSectionedItemImageShape)
+{
+    /// A 1:1 image.
+    TVTopShelfSectionedItemImageShapeSquare,
+
+    /// A 2:3 poster image.
+    TVTopShelfSectionedItemImageShapePoster,
+
+    /// A 16:9 image.
+    TVTopShelfSectionedItemImageShapeHDTV NS_SWIFT_NAME(hdtv)
+} API_AVAILABLE(tvos(13.0)) NS_SWIFT_NAME(TVTopShelfSectionedItem.ImageShape);
+
+/// An object that represents a single item in the sectioned content style.
+API_AVAILABLE(tvos(13.0))
+@interface TVTopShelfSectionedItem : TVTopShelfItem
+
+/// The shape of the item's image.
+///
+/// The default value is `.square`.
+@property (nonatomic) TVTopShelfSectionedItemImageShape imageShape;
+
+/// How far into the item the user has played.
+///
+/// Must be a number in the range `0...1`.
+@property (nonatomic) double playbackProgress;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVUserManager.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVUserManager.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVUserManager.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVUserManager.h	2019-06-02 01:39:56.000000000 -0400
@@ -0,0 +1,86 @@
+//
+//  TVUserManager.h
+//  TVServices Framework
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <TVServices/TVServicesDefines.h>
+#import <TVServices/TVAppProfileDescriptor.h>
+
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*
+ User identifiers are ASCII strings of 64 characters or less. They should never be shown to the user in UI, as they will be meaningless to the user.  These identifiers should be compared case-sensitively (e.g., isEqual: is just fine).
+ */
+typedef NSString *TVUserIdentifier NS_SWIFT_BRIDGED_TYPEDEF;
+
+
+/*!
+ @class         TVUserManager
+ @abstract      Allows apps to maintain a mapping from system users to preferred app-specific profiles.
+ @discussion    Applications sometimes have their own notion of a "profile", to track users' preferences or other state. This class allows an application to find out which user that the system is currently focused on, and manage mappings from the users to their preferred profiles.
+
+ You can allocate and init TVUserManagers as you need them; they will all return and store the same information, as this is just an interface to common underlying system facilities.  You can discard the TVUserManager when you're done with it, you don't need to hold onto one either, unless you want to observe one's properties via KVO.
+
+ Apps must have the "com.apple.developer.user-management" entitlement, with array value containing the string object @"get-current-user", to make use of this API.  You should do this by turning on the <TBD NAME IN PROGRESS> Capability in the Capabilities tab of your project's app target settings in Xcode.
+
+ An application would typically read the currentUserIdentifier property at launch, and if there is a saved preferred profile for that user, adopt that profile without putting up a profile picker. If there is no preference, an application should put up its profile picker and decide whether to save the chosen profile as the user's preferred profile.  An application can also listen for changes in that property, and automatically switch to the new user's preferred profile, if appropriate.
+ */
+API_AVAILABLE(tvos(13.0))
+@interface TVUserManager : NSObject
+
+/*!
+ @property      currentUserIdentifier
+ @abstract      Retrieve the identifier for the current system user.
+ @discussion    This value may be nil if no value is available to the application.  When this is nil or the application has no existing mapping from the user to a preferred profile, the application can put up its profile picker or adopt some other appropriate behavior. For users which are part of the Home this Apple TV is in, this value is the same on all the Apple TVs that are part of that Home.
+ This property is KVO-observable, to watch for changes.  You will need to hold onto a TVUserManager instance to observe this property on it.
+ */
+@property (nonatomic, nullable, readonly) TVUserIdentifier currentUserIdentifier;
+
+/*!
+ @property      userIdentifiersForCurrentProfile
+ @abstract      Tell the system the user identifiers to which the current profile corresponds.
+ @discussion    The value should be an NSArray with the system user identifiers that prefer the current profile in the application. An application which is maintaining system user identifer to profile mappings should write a new value to this set whenever the user changes the current profile within the application. The value of this property can be read, but it simply contains the last value stored in it, and starts empty when an application launches.
+ This property is KVO-observable, to watch for changes.  You will need to hold onto a TVUserManager instance to observe this property on it.
+ */
+@property (nonatomic, copy) NSArray<TVUserIdentifier> *userIdentifiersForCurrentProfile;
+
+/*!
+ @method        presentProfilePreferencePanelWithCurrentSettings:availableProfiles:completion:
+ @abstract      Present a user-to-profile configuration panel to the user.
+ @param currentSettings    All the mappings of system user identifiers to their preferred profile string labels that the application currently has. Profile descriptors with no name (or empty string) are ignored, along with the mapping in the dictionary. Profile descriptors which have names that aren't also in the availableProfiles list are ignored, along with the mapping in the dictionary. Ignored mappings will not be present in the resulting newSettings dictionary. It is not required that the profile descriptor values in the dictionary are the exact instances in the availableProfiles list.
+ @param availableProfiles   A list of profile descriptors initialized with the third-party in-app profiles currently available in the application, from which the user can choose in the user interface. Profile descriptors with no name (or empty string) are ignored. Duplicate profile descriptors are ignored.
+ @param completion      A block to be called when the user interface is dismissed. The dictionary argument to the block will give the new settings as changed by the user. Note that entries in the original settings argument may be missing in the new dictionary, if the user set the preferred profile for a user back to the "no preference" setting. The descriptor objects in the dictionary argument of the completion block come from among the specific instances in the availableProfiles input argument. In other words, the instances in the availableProfiles array are preserved through to the argument to the completion block, and the values of the input existingSettings dictionary are not (unless they happen to be the same objects that appear in the availableProfiles list), but neither are entirely new TVAppProfileDescriptor objects manufactured.
+ @discussion    The system will present a panel to the user which allows the user to configure all the preferred profiles for this application for all users on the system.  Once the user dismisses the panel, the completion callback will give the new settings, which should be saved by the application.  The application should invoke this method from some place in its user interface, perhaps a button in the app's "settings" area.
+ The completion block is executed on an arbitrary dispatch queue / thread.
+ If invoked from within an extension, no UI will be presented and the dictionary parameter to the callback will be empty.
+ */
+- (void)presentProfilePreferencePanelWithCurrentSettings:(NSDictionary<TVUserIdentifier, TVAppProfileDescriptor *> *)currentSettings availableProfiles:(NSArray<TVAppProfileDescriptor *> *)availableProfiles completion:(void (^)(NSDictionary<TVUserIdentifier, TVAppProfileDescriptor *> *newSettings))completion NS_SWIFT_NAME(presentProfilePreferencePanel(currentSettings:availableProfiles:completion:));
+
+/*!
+ @method        shouldStorePreferenceForCurrentUserToProfile:completion:
+ @abstract      Ask the system if a new mapping from the current system user to a user-chosen profile should be created.
+ @param profile     A profile descriptor initialized with the third-party in-app profile information. If the profile descriptor has no name or an empty string name, the answer to the completion block will be NO.
+ @param completion  A block to be called upon completion of the request. The parameter of the block indicates whether or not the application should create a mapping or skip it.
+ @discussion    An application uses this method to confirm with the system that the application should adopt a profile chosen from a profile picker as the preferred profile for that user identifier. The system will usually then ask the user with some user interface what the user wants to do. If the answer is NO, the application should not store the chosen profile as the user's preferred profile. An application should only ask this once per user identifier and profile pair, so even if the answer is NO, the application needs to record that the system has been asked, for that identifier + profile pair.
+ The completion block is executed on an arbitrary dispatch queue / thread.
+ If invoked from within an extension, no UI will be presented and the result will always be NO.
+ */
+- (void)shouldStorePreferenceForCurrentUserToProfile:(TVAppProfileDescriptor *)profile completion:(void (^)(BOOL shouldCreateMapping))completion NS_SWIFT_NAME(shouldStorePreferenceForCurrentUser(to:completion:));
+
+@end
+
+
+/*!
+ @constant      TVUserManagerCurrentUserIdentifierDidChangeNotification
+ @abstract      Posted to the default NSNotificationCenter whenever the current system user changes.
+ @discussion    The object of the notification is nil.
+ */
+TV_EXTERN NSNotificationName const TVUserManagerCurrentUserIdentifierDidChangeNotification NS_SWIFT_NAME(TVUserManager.currentUserIdentifierDidChangeNotification);
+
+
+NS_ASSUME_NONNULL_END
+

```
