#CarPlay.framework
https://github.com/xamarin/xamarin-macios/pull/9479/files

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBaseListItem.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBaseListItem.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBaseListItem.h	2020-06-18 10:43:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBaseListItem.h	2020-07-01 15:14:14.000000000 -0400
@@ -45,6 +45,9 @@
  */
 - (void)setText:(NSString *)text API_AVAILABLE(ios(14.0));
 
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
 @end 
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPContact.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPContact.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPContact.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPContact.h	2020-07-01 15:14:15.000000000 -0400
@@ -0,0 +1,62 @@
+//
+//  CPContact.h
+//  CarPlay
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIKit.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+extern CGSize const CPContactMaximumImageSize;
+
+@class CPEntityButton, UIImage;
+
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPContact : NSObject <NSSecureCoding>
+
+/**
+ Initializes a new contact to be used with @c CPContactTemplate, with a name and image
+ 
+ @param name The name to be displayed for this contact.
+ @param image An image for this contact. The maximum image size in points is CPContactMaximumImageSize; larger images will be scaled down.
+
+ @note Your app should provide a @c UIImage that is display-ready. If necessary for the image, provide
+ light and dark styles by using an asset from your asset catalog, prepared with light and dark styles
+ or by using @c UIImageAsset to combine two @c UIImage instances into a single image with
+ both styles.
+ 
+ @discussion To properly size your list images, your app should consider the display scale of the car screen.
+ See -[CPInterfaceController carTraitCollection].
+ */
+- (instancetype)initWithName:(NSString *)name image:(UIImage *)image;
+
+/**
+ The name that will be displayed for this contact.
+ */
+@property (nonatomic, copy) NSString *name;
+
+/**
+ Image representing the contact
+ */
+@property (nonatomic, strong) UIImage *image;
+
+/**
+ Action buttons that will be displayed with the contact information.
+ */
+@property (nullable, nonatomic, copy) NSArray <CPEntityButton *> *actionButtons;
+
+/**
+ Optional text that will be displayed in addition to the contact name
+ */
+@property (nullable, nonatomic, copy) NSString *subtitle;
+
+/**
+ Optional text that will be displayed in addition to the contact name
+*/
+@property (nullable, nonatomic, copy) NSString *informativeText;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPContactEntity.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPContactEntity.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPContactEntity.h	2020-06-18 10:43:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPContactEntity.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,50 +0,0 @@
-//
-//  CPContactEntity.h
-//  CarPlay
-//
-//  Copyright © 2019 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-#import <CarPlay/CPEntity.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-@class CPImageSet, CPEntityButton;
-
-API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
-@interface CPContactEntity : CPEntity
-
-/**
-Initializes a new person entity to be used with CPEntityTemplate.
-*/
-- (instancetype)init NS_DESIGNATED_INITIALIZER;
-
-/**
-Primary contact name
-*/
-@property (nonatomic, strong) NSAttributedString *name;
-
-/**
-Image representing the contact
-*/
-@property (nullable, nonatomic, strong) CPImageSet *imageSet;
-
-/**
-Buttons appearing at the bottoms of the Contact template
-*/
-@property (nullable, nonatomic, strong) NSArray<CPEntityButton *> *actionButtons;
-
-/**
-Optional: label appearing below the name
-*/
-@property (nullable, nonatomic, strong) NSAttributedString *subtitle;
-
-/**
-Optional: label appearing below the subtitle
-*/
-@property (nullable, nonatomic, strong) NSAttributedString *informativeText;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPContactTemplate.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPContactTemplate.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPContactTemplate.h	2020-06-18 10:43:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPContactTemplate.h	2020-07-01 15:14:15.000000000 -0400
@@ -6,7 +6,7 @@
 //
 
 #import <CarPlay/CPTemplate.h>
-#import <CarPlay/CPContactEntity.h>
+#import <CarPlay/CPContact.h>
 #import <CarPlay/CPBarButtonProviding.h>
 
 
@@ -21,12 +21,12 @@
 /**
 Default Initializer for CPContactTemplate
 */
-- (instancetype)initWithContact:(CPContactEntity *)contact NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithContact:(CPContact *)contact NS_DESIGNATED_INITIALIZER;
 
 /**
 Contact view model, setting updated instance will update template contents.
 */
-@property (nonatomic, strong) CPContactEntity *contact;
+@property (nonatomic, strong) CPContact *contact;
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInformationTemplate.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInformationTemplate.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInformationTemplate.h	2020-06-18 10:43:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInformationTemplate.h	2020-07-01 15:14:15.000000000 -0400
@@ -12,24 +12,19 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface CPInformationTemplate : CPTemplate
 
-- (instancetype)init NS_UNAVAILABLE;
-+ (instancetype)new NS_UNAVAILABLE;
-
-
 /**
-Default Initializer for CPInformationTemplate
+ Initialize a CPInformationTemplate with a title, optional labels, and optional action buttons.
 
-@param title Information template title
-@param labels Information elements of types CPDetailLabel
-@param actionButtons Optional  buttons to appear at the button of the template
+ @param title Information template title
+ @param labels Information elements of types CPDetailLabel
+ @param actionButtons Optional buttons to appear at the button of the template
 
-CPInformationTemplate shows textual information with optional buttons
+ @note The maximum number of labels is 10. If you specify more than 10 labels, only the first 10 will be used.
+ @note The maximum number of action buttons is 3. If you specify more than 3, only the first 3 will be used.
 */
-
 - (instancetype)initWithTitle:(NSAttributedString *)title
                        labels:(nullable NSArray<CPDetailLabel *> *)labels
                 actionButtons:(nullable NSArray<CPEntityButton *> *)actionButtons NS_DESIGNATED_INITIALIZER;
@@ -40,15 +35,26 @@
 @property (nonatomic, strong) NSAttributedString *title;
 
 /**
-A list of label elements of type  CPDetailLabel
+ An array of label elements of type CPDetailLabel.
+ 
+ To update the labels appearing in this information template, assign a new array to this property.
+ 
+ @note The maximum number of labels is 10. If you specify more than 10 labels, only the first 10 will be used.
 */
 @property (nonatomic, strong) NSArray<CPDetailLabel *> *labels;
 
 /**
-Buttons appearing at the bottoms of the Information template
+ An array of action buttons for the information template.
+ 
+ To update the labels appearing in this information template, assign a new array to this property.
+ 
+ @note The maximum number of action buttons is 3. If you specify more than 3, only the first 3 will be used.
 */
 @property (nonatomic, strong) NSArray<CPEntityButton *> *actionButtons;
 
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h	2020-06-18 10:42:07.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h	2020-07-01 15:14:14.000000000 -0400
@@ -15,6 +15,8 @@
 @class CPManeuver, CPNavigationAlert;
 @protocol CPInterfaceControllerDelegate;
 
+extern NSString * const CarPlayErrorDomain;
+
 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface CPInterfaceController : NSObject
 
@@ -37,44 +39,83 @@
 /**
  Set the root template. If no existing templates exist in the template navigation hierarchy, the animated flag will be ignored.
  If there is an existing template navigation hierarchy, the existing stack will be replaced by the new root template.
+ 
+ The completion block will be called after the template has been presented. If the template was presented successfully,
+ the boolean parameter will be YES. Otherwise, the boolean parameter will be NO and an @c NSError will be provided describing the failure.
+ 
+ @note If the template presentation is not successful AND no completion block is specified, an exception will be thrown.
  */
-- (void)setRootTemplate:(__kindof CPTemplate *)rootTemplate animated:(BOOL)animated;
+- (void)setRootTemplate:(__kindof CPTemplate *)rootTemplate
+               animated:(BOOL)animated
+             completion:(nullable void (^)(BOOL, NSError * _Nullable))completion API_AVAILABLE(ios(14.0));
 
 /**
  Push a new template onto the template navigation hierarchy, showing it immediately.
+ 
+ The completion block will be called after the template has been presented. If the template was presented successfully,
+ the boolean parameter will be YES. Otherwise, the boolean parameter will be NO and an @c NSError will be provided describing the failure.
+ 
+ @note If the template presentation is not successful AND no completion block is specified, an exception will be thrown.
  */
-- (void)pushTemplate:(__kindof CPTemplate *)templateToPush animated:(BOOL)animated;
+- (void)pushTemplate:(__kindof CPTemplate *)templateToPush
+            animated:(BOOL)animated
+          completion:(nullable void (^)(BOOL, NSError * _Nullable))completion API_AVAILABLE(ios(14.0));
 
 /**
  Pop back a single level in the template navigation hierarchy.
+ The completion block will be called after the pop completes.
+ The success parameter in the completion block indicates if any template was popped.
  */
-- (void)popTemplateAnimated:(BOOL)animated;
+- (void)popTemplateAnimated:(BOOL)animated
+                 completion:(nullable void (^)(BOOL, NSError * _Nullable))completion API_AVAILABLE(ios(14.0));
 
 /**
  Pop back to the first template in the template navigation hierarchy.
+ The completion block will be called after the pop completes.
+ The success parameter in the completion block indicates if any templates were popped.
  */
-- (void)popToRootTemplateAnimated:(BOOL)animated;
+- (void)popToRootTemplateAnimated:(BOOL)animated
+                       completion:(nullable void (^)(BOOL, NSError * _Nullable))completion API_AVAILABLE(ios(14.0));
 
 /**
  Pop back to a specified template.
  
  targetTemplate must exist in the current template navigation hierarchy.
- */
-- (void)popToTemplate:(__kindof CPTemplate *)targetTemplate animated:(BOOL)animated;
+ 
+ The completion block will be called after the pop completes.
+ If the specified template does not exist in the template stack,
+ the completion block will be called with a success parameter of NO and a non-nil NSError.
+ */
+- (void)popToTemplate:(__kindof CPTemplate *)targetTemplate
+             animated:(BOOL)animated
+           completion:(nullable void (^)(BOOL, NSError * _Nullable))completion API_AVAILABLE(ios(14.0));
 
 /**
  Present a template modally over the navigation hierarchy. Only one template may be presented at a time.
 
  @note Supported template types: @c CPActionSheetTemplate, @c CPAlertTemplate, @c CPVoiceControlTemplate
+ 
+ The completion block will be called after the template has been presented. If the template was presented successfully,
+ the boolean parameter will be YES. Otherwise, the boolean parameter will be NO and an @c NSError will be provided describing the failure.
+ 
+ @note If the template presentation is not successful AND no completion block is specified, an exception will be thrown.
  */
-- (void)presentTemplate:(__kindof CPTemplate *)templateToPresent animated:(BOOL)animated;
+- (void)presentTemplate:(__kindof CPTemplate *)templateToPresent
+               animated:(BOOL)animated
+             completion:(nullable void (^)(BOOL, NSError * _Nullable))completion API_AVAILABLE(ios(14.0));
 
 /**
  Dismiss the current modally-presented template, optionally animating the dismissal.
 
  @note If there is no current modally-presented template, this method will have no effect.
+ 
+ The completion block will be called after the template has been dismissed. If the template was dismissed successfully,
+ the boolean parameter will be YES. Otherwise, the boolean parameter will be NO and an @c NSError will be provided describing the failure.
  */
-- (void)dismissTemplateAnimated:(BOOL)animated;
+- (void)dismissTemplateAnimated:(BOOL)animated
+                     completion:(nullable void (^)(BOOL, NSError * _Nullable))completion API_AVAILABLE(ios(14.0));
+
+#pragma mark - Template Access
 
 /**
  The current modally-presented template.
@@ -110,12 +151,57 @@
  display scale matching the scale of the @c carTraitCollection, not the scale of the
  iOS device's screen.
  */
-@property (nonatomic, readonly, strong) UITraitCollection *carTraitCollection;
+@property (nonatomic, readonly, strong) UITraitCollection *carTraitCollection API_AVAILABLE(ios(14.0));
 
-@end
+#pragma mark - Deprecated
 
+/**
+ Set the root template. If no existing templates exist in the template navigation hierarchy, the animated flag will be ignored.
+ If there is an existing template navigation hierarchy, the existing stack will be replaced by the new root template.
+ */
+- (void)setRootTemplate:(__kindof CPTemplate *)rootTemplate animated:(BOOL)animated API_DEPRECATED_WITH_REPLACEMENT("-setRootTemplate:animated:completion:", ios(12.0, 14.0));
+
+/**
+ Push a new template onto the template navigation hierarchy, showing it immediately.
+ */
+- (void)pushTemplate:(__kindof CPTemplate *)templateToPush animated:(BOOL)animated API_DEPRECATED_WITH_REPLACEMENT("-pushTemplate:animated:completion:", ios(12.0, 14.0));
+
+/**
+ Pop back a single level in the template navigation hierarchy.
+ */
+- (void)popTemplateAnimated:(BOOL)animated API_DEPRECATED_WITH_REPLACEMENT("-popTemplateAnimated:completion:", ios(12.0, 14.0));
 
 /**
+ Pop back to the first template in the template navigation hierarchy.
+ */
+- (void)popToRootTemplateAnimated:(BOOL)animated API_DEPRECATED_WITH_REPLACEMENT("-popToRootTemplateAnimated:completion:", ios(12.0, 14.0));
+
+/**
+ Pop back to a specified template.
+ 
+ targetTemplate must exist in the current template navigation hierarchy.
+ */
+- (void)popToTemplate:(__kindof CPTemplate *)targetTemplate animated:(BOOL)animated API_DEPRECATED_WITH_REPLACEMENT("-popToTemplate:animated:completion:", ios(12.0, 14.0));
+
+/**
+ Present a template modally over the navigation hierarchy. Only one template may be presented at a time.
+
+ @note Supported template types: @c CPActionSheetTemplate, @c CPAlertTemplate, @c CPVoiceControlTemplate
+ */
+- (void)presentTemplate:(__kindof CPTemplate *)templateToPresent animated:(BOOL)animated API_DEPRECATED_WITH_REPLACEMENT("-presentTemplate:animated:completion:", ios(12.0, 14.0));
+
+/**
+ Dismiss the current modally-presented template, optionally animating the dismissal.
+
+ @note If there is no current modally-presented template, this method will have no effect.
+ */
+- (void)dismissTemplateAnimated:(BOOL)animated API_DEPRECATED_WITH_REPLACEMENT("-dismissTemplateAnimated:completion:", ios(12.0, 14.0));
+
+@end
+
+/**
+ CPInterfaceControllerDelegate allows your app to observe template visibility lifecycles for
+ the templates presented by your app.
  */
 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @protocol CPInterfaceControllerDelegate <NSObject>
@@ -129,7 +215,6 @@
 
 @end
 
-
 /**
  A set of methods that are called by the @c UIApplication singleton in response to CarPlay lifecycle events.
 
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItem.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItem.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItem.h	2020-06-18 10:43:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItem.h	2020-07-01 15:14:14.000000000 -0400
@@ -21,45 +21,52 @@
 @interface CPListImageRowItem : CPBaseListItem
 
 /**
- Initialize a list image row item with a text string and an array of CPImageSets to use
+ Initialize a list image row item with a text string and an array of @c UIImage
  for the grid of images.
+  
+ Each image should be display-ready, with light and dark variants for day
+ and night mode. Your @c UIImage should contain two @c UIImageAssets, corresponding to
+ night and day mode.
  
- @note The expected image size is given by CPImageRowImageSize. Images provided
+ @note The expected image size is given by @c CPImageRowImageSize. Images provided
  will be resized to this size.
  
  @discussion To properly size your images, your app should size them to the display scale of the car screen.
  See -[CPInterfaceController carTraitCollection].
  */
-- (instancetype)initWithText:(NSString *)text gridImages:(NSArray<CPImageSet *> *)gridImages;
+- (instancetype)initWithText:(NSString *)text images:(NSArray<UIImage *> *)images;
 
 /**
  Read-only access to the grid images shown in a row in the cell.
  
- @note The maximum number of images shown is CPMaximumNumberOfGridImages.
- If you supply more images, only the first CPMaximumNumberOfGridImages will be used.
+ @note The maximum number of images shown is @c CPMaximumNumberOfGridImages.
+ If you supply more images, only the first @c CPMaximumNumberOfGridImages will be used.
  */
 @property (nonatomic, strong, readonly) NSArray<UIImage *> *gridImages;
 
 /**
- Update the grid images displayed in this image row item. If this image row
+ Update the images displayed in this image row item. If this image row
  item is already displayed in a list template, this image row item will be
  automatically reloaded.
  
+ Each image should be display-ready, with light and dark variants for day
+ and night mode. Your @c UIImage should contain two @c UIImageAssets, corresponding to
+ night and day mode.
+ 
  @see To update/reload the title of the image row item, assign to
  the @c text property of the image row item.
  */
-- (void)updateGridImages:(NSArray <CPImageSet *> *)gridImages;
-
-typedef void (^CPListImageRowHandler) (CPListImageRowItem *item,          // The image row item that the user selected.
-                                       NSInteger index,                   // The index of the image in the image row item that the user selected.
-                                       dispatch_block_t completionBlock); // A completion block you must call after processing the user's selection.
+- (void)updateImages:(NSArray <UIImage *> *)gridImages;
 
 /**
- A block that is fired when the user selects one of the images in this image row item.
+ A block that is called when the user selects one of the images in this image row item.
  
  The user may also select the cell itself - for that event, specify a @c listItemHandler.
  */
-@property (nullable, nonatomic, copy) CPListImageRowHandler listImageRowHandler;
+@property (nullable, nonatomic, copy) void (^listImageRowHandler) (CPListImageRowItem *item,          // The image row item that the user selected.
+                                                                   NSInteger index,                   // The index of the image in the image row item that the user selected.
+                                                                   dispatch_block_t completionBlock); // A completion block you must call after processing the user's selection.
+
 
 /**
  The expected image size for the grid images in your @c CPListImageRowItem. Images provided
@@ -72,4 +79,30 @@
 
 @end
 
+@interface CPListImageRowItem (Deprecated)
+
+/**
+ Initialize a list image row item with a text string and an array of @c CPImageSet
+ for the grid of images.
+ 
+ @note The expected image size is given by @c CPImageRowImageSize. Images provided
+ will be resized to this size.
+ 
+ @discussion To properly size your images, your app should size them to the display scale of the car screen.
+ See -[CPInterfaceController carTraitCollection].
+ */
+- (instancetype)initWithText:(NSString *)text gridImages:(NSArray<CPImageSet *> *)gridImages API_DEPRECATED_WITH_REPLACEMENT("-initWithText:images:", ios(14.0, 14.0));
+
+/**
+ Update the grid images displayed in this image row item. If this image row
+ item is already displayed in a list template, this image row item will be
+ automatically reloaded.
+ 
+ @see To update/reload the title of the image row item, assign to
+ the @c text property of the image row item.
+ */
+- (void)updateGridImages:(NSArray <CPImageSet *> *)gridImages API_DEPRECATED_WITH_REPLACEMENT("-updateImages:", ios(14.0, 14.0));
+
+@end
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h	2020-06-06 11:00:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h	2020-07-01 15:12:44.000000000 -0400
@@ -12,8 +12,15 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+/**
+ @c CPListItem describes a single object appearing in a list template.
+ Each @c CPListItem is displayed as a single cell in the list.
+ */
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPListItem : CPBaseListItem
+
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
-typedef NS_ENUM(NSUInteger, CPListItemAccessoryType) {
+typedef NS_ENUM(NSInteger, CPListItemAccessoryType) {
     CPListItemAccessoryTypeNone = 0,             // The list item will render without a trailing accessory, or using your custom image.
     CPListItemAccessoryTypeDisclosureIndicator,  // The list item will display a disclosure indicator on its trailing side.
     CPListItemAccessoryTypeCloud                 // The list item will display a cloud image on its trailing side, perhaps indicating remotely-available content.
@@ -26,18 +33,14 @@
 };
 
 /**
- @c CPListItem describes a single object appearing in a list template.
- Each @c CPListItem is displayed as a single cell in the list.
- */
-API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
-@interface CPListItem : CPBaseListItem
-
-/**
  Initialize a list item with text, detailtext, an image, an accessory type, and an accessory image.
 
  @note The expected size of the image is given by +[CPListItem maximumImageSize].
  Images that are not exactly this size will be resized.
  
+ Your app should provide a @c UIImage that is display-ready, containing
+ two @c UIImageAssets, corresponding to night and day mode.
+ 
  If you specify an @c accessoryImage, your @c accessoryType will be set to @c CPListItemAccessoryTypeNone.
  
  @discussion To properly size your list images, your app should consider the display scale of the car screen.
@@ -50,21 +53,10 @@
                accessoryType:(CPListItemAccessoryType)accessoryType NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(14.0));
 
 /**
- Initialize a list item with text, detailtext, an image, and a disclosure indicator.
-
- @note The expected size of the image is given by +[CPListItem maximumImageSize].
- Images that are not exactly this size will be resized.
- 
- @discussion To properly size your list images, your app should size them to the display scale of the car screen.
- See -[CPInterfaceController carTraitCollection].
- */
-- (instancetype)initWithText:(nullable NSString *)text
-                  detailText:(nullable NSString *)detailText
-                       image:(nullable UIImage *)image
-    showsDisclosureIndicator:(BOOL)showsDisclosureIndicator API_DEPRECATED_WITH_REPLACEMENT("initWithText:detailText:image:accessoryImage:accessoryType:", ios(12.0, 14.0));
-
-/**
  Initialize a list item with text, detail text, and an image.
+ 
+ Your app should provide a @c UIImage that is display-ready, containing
+ two @c UIImageAssets, corresponding to night and day mode.
 
  @note The expected size of the image is given by +[CPListItem maximumImageSize].
  Images that are not exactly this size will be resized.
@@ -83,32 +75,6 @@
                   detailText:(nullable NSString *)detailText;
 
 /**
- Any extra text displayed below the primary text in a cell displaying this list item.
- */
-@property (nullable, nonatomic, copy, readonly) NSString *detailText;
-
-/**
- An image displayed on the leading side of a cell displaying this list item.
-
- @discussion Animated images are not supported. If an animated image is assigned, only the first image will be used.
- To properly size your list images, your app should size them to the display scale of the car screen.
- See -[CPInterfaceController carTraitCollection].
- */
-@property (nullable, nonatomic, strong, readonly) UIImage *image;
-
-/**
- An image displayed on the trailing side of a cell displaying this list item.
- 
- @discussion Animated images are not supported. If an animated image is assigned, only the first image will be used.
- 
- @note The expected size of the image is given by +[CPListItem maximumImageSize].
- Images that are not exactly this size will be resized.
- 
- @note If set, this property takes precedence over the @c accessoryType.
- */
-@property (nullable, nonatomic, strong, readonly) UIImage *accessoryImage;
-
-/**
  An accessory image type to display in the trailing portion of this list item.
  
  @note If you specify a custom accessoryImage, it will take priority over one of the
@@ -117,21 +83,11 @@
 @property (nonatomic, assign) CPListItemAccessoryType accessoryType API_AVAILABLE(ios(14.0));
 
 /**
- If YES, a cell displaying this list item will render with a disclosure indicator
- in the trailing side of the cell.
- 
- @note If set, this property takes precedence over showsCloudLabel.
-
- Defaults to NO.
- */
-@property (nonatomic, readonly, assign) BOOL showsDisclosureIndicator API_DEPRECATED_WITH_REPLACEMENT("CPListItemAccessoryType", ios(12.0, 14.0));
-
-/**
- If YES, a cell displaying this list item will render with an explicit label to the trailing edge of the text
+ If YES, a cell displaying this list item will render with an explicit indicator to the trailing edge of the text
  
  Defaults to NO.
  */
-@property (nonatomic, assign) BOOL showsExplicitLabel API_AVAILABLE(ios(14.0));
+@property (nonatomic, assign, getter=isExplicitContent) BOOL explicitContent API_AVAILABLE(ios(14.0));
 
 /**
  Set a fractional value between 0 and 1 to display a progress bar on this list item.
@@ -169,14 +125,90 @@
 
 /**
  Update the image in this list item, reloading this item in the table if needed.
+ 
+ Your app should provide a @c UIImage that is display-ready, containing
+ two @c UIImageAssets, corresponding to night and day mode.
  */
 - (void)setImage:(UIImage *)image API_AVAILABLE(ios(14.0));
 
 /**
  Update the accessory image in this list item, reloading this item in the table if needed.
+ 
+ Your app should provide a @c UIImage that is display-ready, containing
+ two @c UIImageAssets, corresponding to night and day mode.
  */
 - (void)setAccessoryImage:(UIImage *)accessoryImage API_AVAILABLE(ios(14.0));
 
+/**
+ Any extra text displayed below the primary text in a cell displaying this list item.
+ */
+@property (nullable, nonatomic, copy, readonly) NSString *detailText;
+
+/**
+ An image displayed on the leading side of a cell displaying this list item
+ 
+ Your app should provide a @c UIImage that is display-ready, containing
+ two @c UIImageAssets, corresponding to night and day mode.
+
+ @discussion Animated images are not supported. If an animated image is assigned, only the first image will be used.
+ To properly size your list images, your app should size them to the display scale of the car screen.
+ See -[CPInterfaceController carTraitCollection].
+ */
+@property (nullable, nonatomic, strong, readonly) UIImage *image;
+
+/**
+ An image displayed on the trailing side of a cell displaying this list item.
+ 
+ Your app should provide a @c UIImage that is display-ready, containing
+ two @c UIImageAssets, corresponding to night and day mode.
+ 
+ @discussion Animated images are not supported. If an animated image is assigned, only the first image will be used.
+ 
+ @note The expected size of the image is given by +[CPListItem maximumImageSize].
+ Images that are not exactly this size will be resized.
+ 
+ @note If set, this property takes precedence over the @c accessoryType.
+ */
+@property (nullable, nonatomic, strong, readonly) UIImage *accessoryImage;
+
+#pragma mark - Deprecated
+
+/**
+ If YES, a cell displaying this list item will render with a disclosure indicator
+ in the trailing side of the cell.
+ 
+ @note If set, this property takes precedence over showsCloudLabel.
+
+ Defaults to NO.
+ */
+@property (nonatomic, readonly, assign) BOOL showsDisclosureIndicator API_DEPRECATED_WITH_REPLACEMENT("CPListItemAccessoryType", ios(12.0, 14.0));
+
+
+/**
+ If YES, a cell displaying this list item will render with an explicit label to the trailing edge of the text
+ 
+ Defaults to NO.
+ */
+@property (nonatomic, assign) BOOL showsExplicitLabel API_DEPRECATED_WITH_REPLACEMENT("-explicitContent", ios(14.0, 14.0));
+
+@end
+
+@interface CPListItem (Deprecated)
+
+/**
+ Initialize a list item with text, detailtext, an image, and a disclosure indicator.
+
+ @note The expected size of the image is given by +[CPListItem maximumImageSize].
+ Images that are not exactly this size will be resized.
+ 
+ @discussion To properly size your list images, your app should size them to the display scale of the car screen.
+ See -[CPInterfaceController carTraitCollection].
+ */
+- (instancetype)initWithText:(nullable NSString *)text
+                  detailText:(nullable NSString *)detailText
+                       image:(nullable UIImage *)image
+    showsDisclosureIndicator:(BOOL)showsDisclosureIndicator API_DEPRECATED_WITH_REPLACEMENT("initWithText:detailText:image:accessoryImage:accessoryType:", ios(12.0, 14.0));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMessageListItem.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMessageListItem.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMessageListItem.h	2020-06-06 11:00:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMessageListItem.h	2020-07-01 15:12:44.000000000 -0400
@@ -15,6 +15,13 @@
 extern CGSize const CPMaximumMessageItemImageSize;
 
 /**
+ @c CPMessageListItemLeadingConfiguration encapsulates the configuration options for
+ the leading side of your message list cell.
+ */
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPMessageListItemLeadingConfiguration : NSObject
+
+/**
  Types of glyphs that may appear in the leading region of a message cell.
  */
 typedef NS_ENUM(NSUInteger, CPMessageLeadingItem) {
@@ -23,21 +30,6 @@
     CPMessageLeadingItemStar  // The list item will render with a star glyph on the leading side.
 };
 
-/**
- Types of glyphs that may appear in the trailing region of a message cell.
- */
-typedef NS_ENUM(NSUInteger, CPMessageTrailingItem) {
-    CPMessageTrailingItemNone, // The list item will render without a trailing glyph.
-    CPMessageTrailingItemMute  // The list item will render with a mute glyph on the trailing side.
-};
-
-/**
- @c CPMessageListItemLeadingConfiguration encapsulates the configuration options for
- the leading side of your message list cell.
- */
-API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
-@interface CPMessageListItemLeadingConfiguration : NSObject
-
 @property (nonatomic, readonly, getter=isUnread) BOOL unread;
 @property (nonatomic, readonly) CPMessageLeadingItem leadingItem;
 @property (nonatomic, readonly, nullable) UIImage *leadingImage;
@@ -49,6 +41,10 @@
  will render with an unread indicator and tapping this item will read the conversation. If read,
  no unread indicator will be displayed and tapping this item will compose a new message.
  
+ The image should be display-ready, with light and dark variants for day
+ and night mode. Your @c UIImage should contain two @c UIImageAssets, corresponding to
+ night and day mode.
+ 
  @discussion To properly size your list images, your app should size them to the display scale of the car screen.
  See -[CPInterfaceController carTraitCollection].
  */
@@ -65,6 +61,14 @@
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface CPMessageListItemTrailingConfiguration : NSObject
 
+/**
+ Types of glyphs that may appear in the trailing region of a message cell.
+ */
+typedef NS_ENUM(NSUInteger, CPMessageTrailingItem) {
+    CPMessageTrailingItemNone, // The list item will render without a trailing glyph.
+    CPMessageTrailingItemMute  // The list item will render with a mute glyph on the trailing side.
+};
+
 @property (nonatomic, readonly) CPMessageTrailingItem trailingItem;
 @property (nonatomic, readonly, nullable) UIImage *trailingImage;
 
@@ -72,6 +76,10 @@
  @param trailingItem An optional glyph displayed on the trailing side of the cell.
  @param trailingImage An optional image displayed on the trailing side of the cell.
  
+ The image should be display-ready, with light and dark variants for day
+ and night mode. Your @c UIImage should contain two @c UIImageAssets, corresponding to
+ night and day mode.
+ 
  @discussion To properly size your list images, your app should size them to the display scale of the car screen.
  See -[CPInterfaceController carTraitCollection].
  */
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingButton.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingButton.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingButton.h	2020-06-18 10:43:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingButton.h	2020-07-01 15:14:14.000000000 -0400
@@ -9,15 +9,6 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NS_ENUM(NSUInteger, CPNowPlayingButtonType) {
-    CPNowPlayingButtonTypeShuffle,
-    CPNowPlayingButtonTypeAddToLibrary,
-    CPNowPlayingButtonTypeMore,
-    CPNowPlayingButtonTypePlaybackRate,
-    CPNowPlayingButtonTypeRepeat,
-    CPNowPlayingButtonTypeImage
-};
-
 extern CGSize const CPNowPlayingButtonMaximumImageSize;
 
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
@@ -27,13 +18,56 @@
 - (instancetype)init NS_UNAVAILABLE;
 
 /**
+ Initialize a now playing button with a handler. The handler will be called when the user
+ selects this button.
+ 
+ @note Your app should use this method in one of the six concrete subclasses of @c CPNowPlayingButton.
+ Do not initialize this class directly.
+ */
+- (instancetype)initWithHandler:(void (^ _Nullable)(__kindof CPNowPlayingButton *))handler;
+
+/**
+ A Boolean value indicating whether the button is enabled.
+
+ @discussion Set the value of this property to @c YES to enable the button or @c NO to disable it. The default value of this property is @c YES.
+ */
+@property (nonatomic, assign, getter=isEnabled) BOOL enabled;
+
+/**
+ A Boolean value indicating whether the button is selected. When selected, the button draws with a selected appearance to
+ indicate its selected state.
+ 
+ @discussion Only custom image buttons may display a custom selected state. Other system-provided buttons, like repeat
+ and shuffle, change their selected states depending on what your app reports for current repeat and shuffle states.
+ */
+@property (nonatomic, assign, getter=isSelected) BOOL selected;
+
+/**
+ The custom image, if any, displayed on the button.
+
+ @discussion Animated images are not supported. If an animated image is assigned, only the first image will be used.
+ */
+@property (nullable, nonatomic, readonly, strong) UIImage *image;
+
+#pragma mark - Deprecated
+
+typedef NS_ENUM(NSInteger, CPNowPlayingButtonType) {
+    CPNowPlayingButtonTypeShuffle,
+    CPNowPlayingButtonTypeAddToLibrary,
+    CPNowPlayingButtonTypeMore,
+    CPNowPlayingButtonTypePlaybackRate,
+    CPNowPlayingButtonTypeRepeat,
+    CPNowPlayingButtonTypeImage
+} API_DEPRECATED_WITH_REPLACEMENT("Please use -initWithHandler: in a concrete subclass of CPNowPlayingButton.", ios(14.0, 14.0));
+
+/**
  Initialize a button with a system-provided default image.
  
  @param buttonType A CPNowPlayingButtonType enum. Specifies which CPNowPlayingButton corresponds to which system-provided default image.
  @param handler A block to execute when the user selects the button. The block has no return value and takes the selected button as its only parameter.
  */
 - (instancetype)initWithButtonType:(CPNowPlayingButtonType)buttonType
-                           handler:(void (^ _Nullable)(CPNowPlayingButton *nowPlayingButton))handler;
+                           handler:(void (^ _Nullable)(CPNowPlayingButton *nowPlayingButton))handler API_DEPRECATED_WITH_REPLACEMENT("Please use -initWithHandler: in a concrete subclass of CPNowPlayingButton.", ios(14.0, 14.0));
 
 /**
  Initialize a button with a custom image.
@@ -42,35 +76,64 @@
  @param handler A block to execute when the user selects the button. The block has no return value and takes the selected button as its only parameter.
  */
 - (instancetype)initWithImage:(UIImage *)image
-                      handler:(void (^ _Nullable)(CPNowPlayingButton *nowPlayingButton))handler;
+                      handler:(void (^ _Nullable)(CPNowPlayingButton *nowPlayingButton))handler API_DEPRECATED_WITH_REPLACEMENT("Please use -initWithHandler: in a concrete subclass of CPNowPlayingButton.", ios(14.0, 14.0));
 
 /**
  The type of button on the now playing template. For buttons using a custom image, the type is CPNowPlayingButtonTypeImage.
  */
-@property (nonatomic, readonly) CPNowPlayingButtonType nowPlayingButtonType;
+@property (nonatomic, readonly) CPNowPlayingButtonType nowPlayingButtonType API_DEPRECATED_WITH_REPLACEMENT("Please use concrete subclasses of CPNowPlayingButton.", ios(14.0, 14.0));
+
+@end
 
 /**
- A Boolean value indicating whether the button is enabled.
+ A now playing button that indicates the current shuffle mode for your app.
+ */
+@interface CPNowPlayingShuffleButton : CPNowPlayingButton
+@end
 
- @discussion Set the value of this property to @c YES to enable the button or @c NO to disable it. The default value of this property is @c YES.
+/**
+ A now playing button that can be used to allow the user to add the current
+ playing item to a collection, like their library.
  */
-@property (nonatomic, assign, getter=isEnabled) BOOL enabled;
+@interface CPNowPlayingAddToLibraryButton : CPNowPlayingButton
+@end
 
 /**
- A Boolean value indicating whether the button is selected. When selected, the button draws with a selected appearance to
- indicate its selected state.
- 
- @discussion Only custom image buttons may display a custom selected state. Other system-provided buttons, like repeat
- and shuffle, change their selected states depending on what your app reports for current repeat and shuffle states.
+ A now playing button that shows a callout-style action. For example,
+ your app could present a @c CPActionSheetTemplate to show more actions
+ when the user taps this button.
  */
-@property (nonatomic, assign, getter=isSelected) BOOL selected;
+@interface CPNowPlayingMoreButton : CPNowPlayingButton
+@end
 
 /**
- The custom image, if any, displayed on the button.
+ A now playing button that shows the current playback rate and allows
+ the user to cycle between different playback rates provided by your app.
+ */
+@interface CPNowPlayingPlaybackRateButton : CPNowPlayingButton
+@end
 
- @discussion Animated images are not supported. If an animated image is assigned, only the first image will be used.
+/**
+ A now playing button that shows the current repeat state, like "once"
+ or "all".
  */
-@property (nullable, nonatomic, readonly, strong) UIImage *image;
+@interface CPNowPlayingRepeatButton : CPNowPlayingButton
+@end
+
+/**
+ A now playing button that shows a custom image provided by your app
+ for any other custom actions on the now playing screen.
+ */
+@interface CPNowPlayingImageButton : CPNowPlayingButton
+
+/**
+ Initialize a button with a custom image.
+ 
+ @param image A custom image for this button. The maximum image size is CPNowPlayingButtonMaximumImageSize; larger images will be scaled down.
+ @param handler A block to execute when the user selects the button. The block has no return value and takes the selected button as its only parameter.
+ */
+- (instancetype)initWithImage:(UIImage *)image
+                      handler:(void (^ _Nullable)(__kindof CPNowPlayingButton *))handler;
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingTemplate.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingTemplate.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingTemplate.h	2020-06-18 10:43:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingTemplate.h	2020-07-01 15:14:14.000000000 -0400
@@ -15,7 +15,7 @@
 @class CPNowPlayingTemplate;
 
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
-@protocol CPNowPlayingTemplateDelegate <NSObject>
+@protocol CPNowPlayingTemplateObserver <NSObject>
 @optional
 
 /**
@@ -32,6 +32,10 @@
 
 @end
 
+API_DEPRECATED_WITH_REPLACEMENT("CPNowPlayingTemplateObserver", ios(14.0, 14.0))
+@protocol CPNowPlayingTemplateDelegate <CPNowPlayingTemplateObserver>
+@end
+
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface CPNowPlayingTemplate : CPTemplate
 
@@ -46,15 +50,21 @@
  When the system needs to present now playing on behalf of your app, it will present
  this shared instance.
  */
-+ (instancetype)sharedNowPlayingTemplate;
+@property (nonatomic, strong, class) CPNowPlayingTemplate *sharedTemplate;
 
++ (instancetype)sharedNowPlayingTemplate API_DEPRECATED_WITH_REPLACEMENT("+sharedTemplate", ios(14.0, 14.0));
 - (instancetype)init NS_UNAVAILABLE;
 + (instancetype)new NS_UNAVAILABLE;
 
 /**
- The template's delegate is informed of Now Playing events.
+ Add an observer. Observers are notified about now playing template events.
+ */
+- (void)addObserver:(id <CPNowPlayingTemplateObserver>)observer;
+
+/**
+ Remove an observer.
  */
-@property (nullable, nonatomic, weak) id<CPNowPlayingTemplateDelegate> delegate;
+- (void)removeObserver:(id <CPNowPlayingTemplateObserver>)observer;
 
 /**
  Playback control buttons on the Now Playing screen, like repeat, shuffle, and more.
@@ -63,7 +73,7 @@
  
  @discussion Buttons are filled in array order, from the leading side to the trailing side of the screen.
  */
-@property (nonatomic, strong, readonly) NSArray<CPNowPlayingButton *> *nowPlayingButtons;
+@property (nonatomic, strong, readonly) NSArray<__kindof CPNowPlayingButton *> *nowPlayingButtons;
 
 /**
  A Boolean value indicating whether the "Up Next" button on the upper right of a Now Playing view is enabled.
@@ -95,7 +105,14 @@
 /**
  Update the buttons displayed in this Now Playing template.
  */
-- (void)updateNowPlayingButtons:(NSArray <CPNowPlayingButton *> *)nowPlayingButtons;
+- (void)updateNowPlayingButtons:(NSArray <__kindof CPNowPlayingButton *> *)nowPlayingButtons;
+
+#pragma mark - Deprecated
+
+/**
+ The template's delegate is informed of Now Playing events.
+ */
+@property (nullable, nonatomic, weak) id<CPNowPlayingTemplateDelegate> delegate API_DEPRECATED_WITH_REPLACEMENT("-addObserver:", ios(14.0, 14.0));
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterest.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterest.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterest.h	2020-06-18 10:43:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterest.h	2020-07-01 15:14:15.000000000 -0400
@@ -2,68 +2,101 @@
 //  CPPointOfInterest.h
 //  CarPlay
 //
-//  Copyright © 2019 Apple Inc. All rights reserved.
+//  Copyright © 2020 Apple Inc. All rights reserved.
 //
 
-#import <CarPlay/CPEntity.h>
-#import <Foundation/Foundation.h>
-
-@class MKMapItem, CPImageSet, CPEntityButton;
+#import <UIKit/UIKit.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
+@class MKMapItem, CPEntityButton;
+
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
-@interface CPPointOfInterest : CPEntity
+@interface CPPointOfInterest : NSObject <NSSecureCoding>
 
 /**
-Default Initializer for  CPPointOfInterestTemplate
+ Initializes a point of interest to be used with @c CPPointOfInterestTemplate
 
-@param location Location indicator use by map annotations.
-@param title Primary title for this point of interest
-@param subtitle Optional: Secondary title for this point of interest
-@param informativeText Optional: tertirary label for this point of interest
-@param pinImageSet Optional: a custom map annotation image
+ @param location Location indicator use by map annotations.
+ @param title Primary title for this point of interest
+ @param subtitle Optional: Secondary title for this point of interest
+ @param summary Optional: Summary text for this point of interest
+ @param detailTitle Optional: Title to be used when POI detail card is visible
+ @param detailSubtitle Optional: Subtitle to be used when POI detail card is visible
+ @param detailSummary Optional: Summary text to be used when POI detail card is visible
+ @param pinImage Optional: a custom map annotation image
+ 
+ @note When providing an image, your app should provide a @c UIImage that is display-ready. If necessary for the image, provide
+ light and dark styles by using an asset from your asset catalog, prepared with light and dark styles
+ or by using @c UIImageAsset to combine two @c UIImage instances into a single image with
+ both styles.
+ 
+ CPPointOfInterest instances appear on the Point of Interest map view as both selectable items in the table view overlay and as map annotations.
+ */
+- (instancetype)initWithLocation:(MKMapItem *)location
+                           title:(NSString *)title
+                        subtitle:(nullable NSString *)subtitle
+                         summary:(nullable NSString *)summary
+                     detailTitle:(nullable NSString *)detailTitle
+                  detailSubtitle:(nullable NSString *)detailSubtitle
+                   detailSummary:(nullable NSString *)detailSummary
+                        pinImage:(nullable UIImage *)pinImage NS_DESIGNATED_INITIALIZER;
 
-CPPointOfInterest instances appear on the Point of Interest map view as both selectable items in the table view overlay and as map annotations.
-*/
+/**
+ Location associated with this point of interest
+ */
+@property (nonatomic, strong) MKMapItem *location;
 
-- (instancetype)initWithLocation:(MKMapItem *)location
-                           title:(NSAttributedString *)title
-                        subtitle:(nullable NSAttributedString *)subtitle
-                 informativeText:(nullable NSAttributedString *)informativeText
-                    pinImageSet:(nullable CPImageSet *)pinImageSet NS_DESIGNATED_INITIALIZER;
+/**
+ Primary title for this point of interest
+ */
+@property (nonatomic, copy) NSString *title;
 
+/**
+ Subtitle for this point of interest
+ */
+@property (nonatomic, copy, nullable) NSString *subtitle;
 
-- (instancetype)init NS_UNAVAILABLE;
-+ (instancetype)new NS_UNAVAILABLE;
+/**
+ Summary text for this point of interest
+ */
+@property (nonatomic, copy, nullable) NSString *summary;
 
-@property (nonatomic, readonly) MKMapItem *location;
+/**
+ Title to be used when POI detail card is visible
+ 
+ @note If not provided, the point of interest will fall back to displaying @c title
+ */
+@property (nonatomic, strong, nullable) NSString *detailTitle;
 
 /**
- Point of Interest table cell properties
-*/
-@property (nonatomic, readonly) NSAttributedString *title;
-@property (nonatomic, readonly) NSAttributedString *subtitle;
-@property (nonatomic, readonly) NSAttributedString *informativeText;
+ Subtitle to be used when POI detail card is visible
+ 
+ @note If not provided, the point of interest will fall back to displaying @c subtitle
+ */
+@property (nonatomic, strong, nullable) NSString *detailSubtitle;
 
 /**
-Image used for map view annotations
-*/
-@property (nonatomic, strong) CPImageSet *pinImageSet;
+ Summary text to be used when POI detail card is visible.
+ 
+ @note If not provided, the point of interest will fall back to displaying @c summary
+ */
+@property (nonatomic, strong, nullable) NSString *detailSummary;
 
 /**
-Point of Interest secondary card details
-*/
-@property (nonatomic, strong, nullable) NSAttributedString *detailsTitle;
-@property (nonatomic, strong, nullable) NSAttributedString *detailsSubtitle;
-@property (nonatomic, strong, nullable) NSAttributedString *detailsInformativeText;
+ Image used for map view annotations
+ */
+@property (nonatomic, strong, nullable) UIImage *pinImage;
 
 /**
-Point of Interest secondary card buttons
+Point of Interest detail card buttons
 */
 @property (nullable, nonatomic, strong) CPEntityButton *primaryButton;
 @property (nullable, nonatomic, strong) CPEntityButton *secondaryButton;
 
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterestTemplate.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterestTemplate.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterestTemplate.h	2020-06-18 10:43:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterestTemplate.h	2020-07-01 15:14:14.000000000 -0400
@@ -16,12 +16,12 @@
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
 
 @protocol CPPointOfInterestTemplateDelegate <NSObject>
+@required
 
 /**
  The user has changed the map region on the Points of Interest template. Your application
  should return an updated entity reflecting points of interest contained by the new region..
  */
-@required
 - (void)pointOfInterestTemplate:(CPPointOfInterestTemplate *)aTemplate didChangeMapRegion:(MKCoordinateRegion)region;
 
 @end
@@ -29,21 +29,21 @@
 
 @interface CPPointOfInterestTemplate : CPTemplate
 
-- (instancetype)init NS_UNAVAILABLE;
-+ (instancetype)new NS_UNAVAILABLE;
-
-
 /**
-Default Initializer for CPPointOfInterestTemplate
-
-CPPointOfInterestTemplate display a map view with selectable points of interest.
+ CPPointOfInterestTemplate displays a map view with selectable points of interest.
  
  @param title Template title
- @param pointsOfInterest Points ot Interests to be presented in a map view
- @param selectedIndex  Index of selected point of interest instance referenced in the pointsOfInterest arary, use NSNotFound to indicate no selection.
+ @param pointsOfInterest Points of interest to be presented in the map.
+ @param selectedIndex Index of selected point of interest instance referenced in the pointsOfInterest array. Use NSNotFound to indicate no selection.
+ 
+ @note the maximum number of POIs is 12. If you provide more than 12, only the first 12 will be used.
 */
+- (instancetype)initWithTitle:(NSAttributedString *)title
+             pointsOfInterest:(NSArray<CPPointOfInterest*> *)pointsOfInterest
+                selectedIndex:(NSInteger)selectedIndex NS_DESIGNATED_INITIALIZER;
 
-- (instancetype)initWithTitle:(NSAttributedString *)title pointsOfInterest:(NSArray<CPPointOfInterest*> *)pointsOfInterest selectedIndex:(NSInteger)selectedIndex NS_DESIGNATED_INITIALIZER;
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
 
 /**
 Template title appears on the template point of interest picker
@@ -53,8 +53,10 @@
 /**
 Update the template with a list of points of interests to dispay
  
- @param pointsOfInterest Points ot Interests to be presented in a map view
- @param selectedIndex  Index of selected point of interest instance references in the pointsOfInterest arary, use NSNotFound to indicate no selection.
+ @param pointsOfInterest Points of interest to be presented in the map.
+ @param selectedIndex  Index of selected point of interest instance referenced in the pointsOfInterest array. Use NSNotFound to indicate no selection.
+ 
+ @note the maximum number of POIs is 12. If you provide more than 12, only the first 12 will be used.
 */
 - (void)setPointsOfInterest:(NSArray<CPPointOfInterest*> *)pointsOfInterest selectedIndex:(NSInteger)selectedIndex;
 
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplate.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplate.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplate.h	2020-06-18 10:43:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplate.h	2020-07-01 15:14:14.000000000 -0400
@@ -31,7 +31,7 @@
  
  @note Your template should specify either a @c tabSystemItem OR both a @c tabImage and @c tabTitle.
  */
-@property (nullable, nonatomic, copy) NSString *tabTitle;
+@property (nullable, nonatomic, copy) NSString *tabTitle API_AVAILABLE(ios(14.0));
 
 /**
  When this template is the first template displayed in a @c CPTabBarTemplate's tab, the tab will inherit
@@ -39,7 +39,7 @@
  
  @note Your template should specify either a @c tabSystemItem OR both a @c tabImage and @c tabTitle.
  */
-@property (nullable, nonatomic, strong) UIImage *tabImage;
+@property (nullable, nonatomic, strong) UIImage *tabImage API_AVAILABLE(ios(14.0));
 
 /**
  When this template is the first template displayed in a @c CPTabBarTemplate's tab, the tab will inherit
@@ -47,7 +47,7 @@
  
  @note Your template should specify either a @c tabSystemItem OR both a @c tabImage and @c tabTitle.
  */
-@property (nonatomic) UITabBarSystemItem tabSystemItem;
+@property (nonatomic) UITabBarSystemItem tabSystemItem API_AVAILABLE(ios(14.0));
 
 /**
  When this template is the first template displayed in a @c CPTabBarTemplate's tab, the tab may optionally
@@ -55,7 +55,7 @@
  
  @note This defaults to NO. Specify YES to display a badge indicator on this tab.
 */
-@property (nonatomic) BOOL showsTabBadge;
+@property (nonatomic) BOOL showsTabBadge API_AVAILABLE(ios(14.0));
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h	2020-06-18 10:43:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h	2020-07-01 15:14:14.000000000 -0400
@@ -12,7 +12,7 @@
 #import <CarPlay/CPAlertTemplate.h>
 #import <CarPlay/CPBarButton.h>
 #import <CarPlay/CPBarButtonProviding.h>
-#import <CarPlay/CPContactEntity.h>
+#import <CarPlay/CPContact.h>
 #import <CarPlay/CPContactTemplate.h>
 #import <CarPlay/CPDashboardButton.h>
 #import <CarPlay/CPDashboardController.h>

```